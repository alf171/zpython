
class Json:
    def __init__(self) -> None:
        pass

    @staticmethod
    def loads(text: str) -> dict[str, dict[str, dict[str, str]] | str]:
        result: dict[str, dict[str, dict[str, str]] | str] = {}
        parser = _Parser(text)
        # consume {
        if parser._take(cast(char, '{')) == False:
            return result
        # consume until }
        while parser._take(cast(char, '}')) == False:
            key = parser._key()
            value = parser._value()
            result[key] = cast(dict[str, dict[str, str]] | str, value)

        if parser.valid:
            return result
        
        return ""

class _Parser:
    def __init__(self, text: str) -> None:
        self.text: str = text
        self.pos: int = 0
        self.valid: int = 1

    def _take(self, expected: char) -> bool:
        while self.pos < len(self.text):
            byte = self.text[self.pos]
            if byte != cast(char, ' '):
                if byte != expected:
                    return False
                self.pos += 1
                return True
            self.pos += 1
        return False

    def _key(self) -> str:
        quote: char = '"'
        if self._take(quote):
            start = self.pos
            while self.pos < len(self.text):
                if self.text[self.pos] == quote:
                    end = self.pos
                    self.pos += 1
                    if self._take(cast(char, ':')):
                        return self._slice(start, end)
                    self.valid = 0
                    return ""
                self.pos += 1
        self.valid = 0
        return ""

    def _value(self) -> str:
        start = self.pos
        comma: char = ","
        close_bracket: char = "}"
        while self.pos < len(self.text):
            byte = self.text[self.pos]
            if byte != comma and byte != close_bracket:
                self.pos += 1
            else:
                return self._slice(start, self.pos)
        # invalid
        self.valid = 0
        return ""

    def _slice(self, start: int, end: int) -> str:
        size = end - start
        data: array[char] = array_empty(size + 1)
        for i in range(size):
            data[i] = self.text[start + i]
        data[size] = char(0)
        return str(data)
