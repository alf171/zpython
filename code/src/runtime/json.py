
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

    def as_string(self) -> str:
        parser = _Parser(self.text)
        parser.pos = self.start
        return parser._string()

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
            result[key] = parser._integer()
            if parser._take(',') == False:
                return result
        return result

    def as_string_list(self) -> list[str]:
        result: list[str] = []
        parser = _Parser(self.text)
        parser.pos = self.start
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

    def as_int_list(self) -> list[int]:
        result: list[int] = []
        parser = _Parser(self.text)
        parser.pos = self.start
        # consume {
        if parser._take('[') == False:
            return result
        # consume until ] or ,
        while parser.pos < self.end:
            if parser._take(']'):
                 return result
            result.append(parser._integer())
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
            # skip ascii whitespace chars
            if int(byte) > 32:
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
        escape: char = '\\'
        escapes: int = 0
        if self._take(quote):
            start = self.pos
            while self.pos < len(self.text):
                if self.text[self.pos] == escape:
                    self.pos += 1
                    escapes += 1
                elif self.text[self.pos] == quote:
                    end = self.pos
                    self.pos += 1
                    return self._slice(start, end, escapes)
                self.pos += 1
        self.valid = 0
        return ""

    def _integer(self) -> int:
        negative: bool = self._take("-")
        value: int = 0
        start = self.pos
        while self.pos < len(self.text):
            b = int(self.text[self.pos])
            if b < 48 or 57 < b:
                break
            value = value * 10 + (b - 48)
            self.pos += 1
        if self.pos == start:
            self.valid = 0
        if negative:
            return -value
        return value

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
        opening_array: char = '['
        closing_array: char = ']'
        comma: char = ','
        quote: char = '"'
        escape: char = '\\'
        in_string: bool = False
        while self.pos < end:
            byte = self.text[self.pos]
            if in_string:
                if byte == escape:
                    self.pos += 1
                elif byte == quote:
                    in_string = False
            elif byte == quote:
                in_string = True
            elif byte == opening or byte == opening_array:
                depth += 1
            elif byte == closing or byte == closing_array:
                if depth == 0:
                    return
                depth -= 1
            elif byte == comma:
                if depth == 0:
                    return
            self.pos += 1

    def _slice(self, start: int, end: int, escapes: int = 0) -> str:
        if escapes == 0:
            return self.text._slice(start, end)
        # if we have escapes we need to use those as indications which str._slice wont
        size = end - start - escapes
        data: array[char] = array_empty(size + 1)
        for i in range(size):
            # ascii 92 is `\`
            if int(self.text[start]) == 92:
                start += 1
            data[i] = self.text[start]
            start += 1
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
