
class Ops(Enum):
    BUFFER = 0
    NOOP = 1
    ADD = 2
    SUB = 3
    MUL = 4
    DIV = 5
    MATMUL = 6
    TILE_MATMUL = 7
    EXP = 10
    SUM = 11
    MAX = 12
    ARGMAX = 13
    POW = 14
    BROADCAST = 15
    TRANSPOSE = 16
    WHERE = 17
    GT = 18
    GE = 19
    LT = 20
    LE = 21
    EQ = 22
    NE = 23
