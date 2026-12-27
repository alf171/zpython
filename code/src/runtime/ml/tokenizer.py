
class Tokenizer:
    def __init__(self, text: str) -> None:
        model = Json.loads(text)["model"]
        self.regex: str = ""
        # token string to token id
        self.vocab: dict[str, int] = model["vocab"].as_int_dict()
        # raw byte -> initial token id
        # comes from gpt2 byte encoding
        self.byte_ids: array[i32] = array_empty(256)
        token_id: i32 = 0
        for b in range(33, 127):
            self.byte_ids[b] = token_id
            token_id += 1
        for b in range(161, 173):
            self.byte_ids[b] = token_id
            token_id += 1
        for b in range(174, 256):
            self.byte_ids[b] = token_id
            token_id += 1
        for b in range(33):
            self.byte_ids[b] = token_id
            token_id += 1
        for b in range(127, 161):
            self.byte_ids[b] = token_id
            token_id += 1
        self.byte_ids[173] = token_id
        # token -> (rank=priority, merge_id=composite token id)
        self.merges: dict[int, tuple[i32, i32]] = {}
        rules = model["merges"].as_string_list()
        for rank in range(len(rules)):
            left, _, right = rules[rank].partition(" ")
            left_id = self.vocab[left]
            right_id = self.vocab[right]
            merge_id = self.vocab[left + right]
            # TODO: | is cleaner than +
            key = (left_id << 32) + right_id
            self.merges[key] = (rank, i32(merge_id))

    def tokenize(self, text: str) -> list[i32]:
        tokens: list[i32] = []
        start: int = 0
        while start < len(text):
            end = self._next_piece(text, start)
            piece = text._slice(start, end)
            ids = self._encode_piece(piece)
            for i in range(len(ids)):
                tokens.append(ids[i])
            start = end
        return tokens

    def _encode_piece(self, text: str) -> list[i32]:
        tokens: list[i32] = []
        for i in range(len(text)):
            tokens.append(self.byte_ids[int(text[i])])

        # one token or no pairs left
        while len(tokens) > 1:
            best_rank: i32 = 2**31-1
            best_pos: i32 = -1
            best_id: i32 = 0

            for i in range(tokens.size - 1):
                left = int(tokens[i])
                right = int(tokens[i+1])
                key = (left << 32) + right
                if key in self.merges:
                    rank, merge_id = self.merges[key]
                    if rank < best_rank:
                        best_rank = rank
                        best_pos = i
                        best_id = merge_id

            if best_pos == -1:
                return tokens

            # replace the pair + shift
            tokens[best_pos] = best_id
            for i in range(best_pos + 1, tokens.size - 1):
                tokens[i] = tokens[i+1]
            tokens.size -= 1

        return tokens
    
    # replace with regex
    def _next_piece(self, text: str, start: int) -> int:
        i = start
        n = len(text)
        c = text._slice(i, i+1)

        # numbers: \p{N}{1,3}
        if c.isdigit():
            while i < n and i - start < 3:
                if not text._slice(i, i+1).isdigit():
                    return i
                i += 1
            return i

        # Optional prefix before a word
        if not c.isalpha():
            if c == "\n" or c == "\r":
                return start + 1
            if i + 1 >= n:
                return start + 1
            if not text._slice(i+1,i+2).isalpha():
                return start + 1
            i += 1

        # Consume consecutive letters
        while i < n:
            if not text._slice(i, i+1).isalpha():
                return i
            i += 1

        return i
