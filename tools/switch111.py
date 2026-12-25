"""Lower HCC's numeric switches to the instructions Raven's original v1.11 VM runs."""

from struct import Struct, pack_into, unpack_from

HEADER = Struct("<15i")
STATEMENT = Struct("<4H")
FUNCTION_SIZE = 36
EQ, LE, GE, IF, IFNOT, GOTO = 10, 20, 21, 49, 50, 61
SWITCH, CASE, RANGE = 98, 103, 104


def lower_switches(data):
    header = list(HEADER.unpack_from(data))
    start, count, functions, num_functions = header[2], header[3], header[8], header[9]
    end = start + count * STATEMENT.size
    scratch = header[13]
    if (header[:2] != [6, 38488] or end != functions or header[10] != HEADER.size
            or header[12] + 4 * scratch != len(data) or scratch >= 65535):
        raise ValueError("Expected jsHexen2-hcc v6 output for Hexen II v1.11")

    # HCC puts a contiguous table after each switch body. No code runs between
    # the dispatch and its comparisons, so the selector is still in its register.
    code = list(STATEMENT.iter_unpack(data[start:end]))
    selectors = {}
    relocated = []
    size = 0
    for pc, (op, a, b, c) in enumerate(code):
        relocated.append(size)
        size += 4 if op == RANGE else 2 if op == CASE else 1
        if op == SWITCH:
            row = pc + b
            while row < count and code[row][0] in (CASE, RANGE):
                if row in selectors:
                    raise ValueError("Overlapping case tables")
                selectors[row] = a
                row += 1
        elif op >= SWITCH and op not in (CASE, RANGE):
            raise ValueError(f"Unsupported v1.11 opcode {op}")
    relocated.append(size)

    out = bytearray(data[:start])

    def emit(op, a=0, b=0, c=0):
        out.extend(STATEMENT.pack(op, a, b, c))

    def branch(pc, raw):
        target = pc + (raw if raw < 32768 else raw - 65536)
        if not 0 <= target < count:
            raise ValueError("Invalid branch destination")
        delta = relocated[target] - (len(out) - start) // STATEMENT.size
        if not -32768 <= delta <= 32767:
            raise ValueError("v1.11 branch exceeds signed 16-bit range")
        return delta & 65535

    for pc, (op, a, b, c) in enumerate(code):
        if op == SWITCH:
            emit(GOTO, branch(pc, b))
        elif op == CASE:
            emit(EQ, selectors[pc], a, scratch)
            emit(IF, scratch, branch(pc, b))
        elif op == RANGE:
            emit(GE, selectors[pc], a, scratch)
            emit(IFNOT, scratch, 3)
            emit(LE, selectors[pc], b, scratch)
            emit(IF, scratch, branch(pc, c))
        elif op == GOTO:
            emit(GOTO, branch(pc, a))
        elif op in (IF, IFNOT):
            emit(op, a, branch(pc, b))
        else:
            emit(op, a, b, c)

    extra = len(out) - end
    out.extend(data[end:])
    for index in (4, 6, 8, 12):
        header[index] += extra
    for index in range(num_functions):
        offset = header[8] + FUNCTION_SIZE * index
        entry, = unpack_from("<i", out, offset)
        if entry > 0:
            pack_into("<i", out, offset, relocated[entry])

    # The comparison result lives in one unnamed register outside saved globals.
    out.extend(bytes(4))
    header[3] = size
    header[13] += 1
    HEADER.pack_into(out, 0, *header)
    return out
