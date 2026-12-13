
class Tokenizer:
    def __init__(self, file_name: str) -> None:
        file = File(file_name)
        self.regex: str = ""
        # ord(a) -> token_id for byte 97
        self.byte_ids: list[i32] = []
        # token -> (rank=priority, merge_id=composite token id)
        self.merges: dict[int, tuple[i32, i32]] = {}
        file.close()

    def tokenize(self, text: str) -> list[i32]:
        pass
