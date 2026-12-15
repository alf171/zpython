
class Json:
    def __init__(self, text: str, start: int, end: int) -> None:
        self.text: str = text
        self.start: int = start
        self.end: int = end

    @staticmethod
    def loads(text: str) -> Json:
        return Json(text, 0, len(text))

    def __getitem__(self, key: str) -> Json:
        # result: dict[str, dict[str, dict[str, str]] | str] = {}
        parser = _Parser(self.text)
        parser.pos = self.start
        # consume {
        if parser._take('{') == False:
            return Json(self.text, 0, 0)
        while parser.pos < self.end:
            if parser._take('}'):
                return Json(self.text, 0, 0)
            name = parser._key()
            start = parser.pos
            parser._skip_value(self.end)
            if name == key:
                return Json(self.text, start, parser.pos)
            if parser._take(',') == False:
                return Json(self.text, 0, 0)

    def as_int(self) -> int:
        parser = _Parser(self.text)
        return atoi(parser._slice(self.start, self.end))

    def as_int_dict(self) -> dict[str, int]:
        result: dict[str, int] = {}
        parser = _Parser(self.text)
        parser.pos = self.start
        # consume {
        if parser._take('{') == False:
            return result
        # consume until , or }
        while parser.pos < self.end:
            if parser._take('}'):
                 return result
            key = parser._key()
            value = parser._value()
            result[key] = int(atoi(value))
            if parser._take(',') == False:
                return result
        return result

    def as_string_list(self) -> list[str]:
        result: list[str] = []
        parser = _Parser(self.text)
        # consume {
        if parser._take('[') == False:
            return result
        # consume until ] or ,
        while parser.pos < self.end:
            if parser._take(']'):
                 return result
            result.append(parser._string())
            if parser._take(',') == False:
                return result
        return result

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

    # same as _string but extract `:`
    def _key(self) -> str:
        key = self._string()
        if self._take(':') == False:
            self.valid = 0
        return key

    def _string(self) -> str:
        quote: char = '"'
        if self._take(quote):
            start = self.pos
            while self.pos < len(self.text):
                if self.text[self.pos] == quote:
                    end = self.pos
                    self.pos += 1
                    return self._slice(start, end)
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

    # advance to next elem
    def _skip_value(self, end: int) -> None:
        depth: int = 0
        opening: char = '{'
        closing: char = '}'
        comma: char = ','
        while self.pos < end:
            byte = self.text[self.pos]
            if byte == opening:
                depth += 1
            elif byte == closing:
                if depth == 0:
                    return
                depth -= 1
            elif byte == comma:
                if depth == 0:
                    return
            self.pos += 1

    def _slice(self, start: int, end: int) -> str:
        size = end - start
        data: array[char] = array_empty(size + 1)
        for i in range(size):
            data[i] = self.text[start + i]
        data[size] = char(0)
        return str(data)

    def _nested_object(self) -> dict[str, dict[str, str]]:
        result: dict[str, dict[str, str]] = {}
        while self._take('}') == False:
            key = self._key()
            if self._take('{'):
                result[key] = self._leaf_object()
            if self._take(',') == False:
                self._take('}')
                return result
        return result

    def _leaf_object(self) -> dict[str, str]:
        result: dict[str, str] = {}
        while self._take('}') == False:
            key = self._key()
            result[key] = self._value()
            # no , means we are at last elem
            if self._take(',') == False:
                self._take('}')
                return result
        return result
