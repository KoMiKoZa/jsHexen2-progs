"""Run with python -m unittest tools.test_switch111 from the repository root."""

import struct
import unittest

from build import check_v111_builtins
from tools.switch111 import HEADER, STATEMENT, lower_switches


def sample(code, builtin=-67):
    # v6 section order from jsHexen2-hcc. Leave empty definition tables.
    functions = HEADER.size + len(code) * STATEMENT.size
    globals_start = functions + 72
    header = HEADER.pack(6, 38488, HEADER.size, len(code), globals_start, 0,
                         globals_start, 0, functions, 2, HEADER.size, 0, globals_start, 40, 0)
    body = b"".join(STATEMENT.pack(*(operand & 65535 for operand in row)) for row in code)
    entries = struct.pack("<i32xi32x", builtin, len(code) - 1)
    return header + body + entries + bytes(160)


class SwitchTests(unittest.TestCase):
    def test_numeric_dispatch(self):
        # The range and the single case can overlap. Preserve first-match order,
        # the default jump and the following function's entry point.
        raw = sample([
            (98, 30, 4, 0), (43, 31, 0, 0), (43, 32, 0, 0), (43, 33, 0, 0),
            (104, 35, 36, -3), (103, 37, -3, 0), (61, -3, 0, 0),
            (49, 38, -7, 0),
        ])
        result = lower_switches(raw)
        header = HEADER.unpack_from(result)
        code = list(STATEMENT.iter_unpack(result[header[2]:header[8]]))
        self.assertEqual(code, [
            (61, 4, 0, 0), (43, 31, 0, 0), (43, 32, 0, 0), (43, 33, 0, 0),
            (21, 30, 35, 40), (50, 40, 3, 0), (20, 30, 36, 40), (49, 40, 65536 - 6, 0),
            (10, 30, 37, 40), (49, 40, 65536 - 7, 0), (61, 65536 - 7, 0, 0),
            (49, 38, 65536 - 11, 0),
        ])
        self.assertEqual(struct.unpack_from("<i32xi", result, header[8]), (-67, 11))
        self.assertEqual(header[13], 41)
        self.assertEqual(len(result), header[12] + 4 * header[13])

    def test_nested_switches_use_their_own_selectors(self):
        raw = sample([(98, 28, 5, 0), (98, 29, 2, 0), (43, 30, 0, 0),
                      (103, 31, -1, 0), (61, 2, 0, 0), (103, 32, -4, 0), (0, 0, 0, 0)])
        result = lower_switches(raw)
        h = HEADER.unpack_from(result)
        comparisons = [row for row in STATEMENT.iter_unpack(result[h[2]:h[8]]) if row[0] == 10]
        self.assertEqual(comparisons, [(10, 29, 31, 40), (10, 28, 32, 40)])

    def test_expansion_builtins_and_non_numeric_switches_fail(self):
        for number in (39, 99, 106, 411):
            with self.assertRaises(ValueError):
                check_v111_builtins(sample([(0, 0, 0, 0)], -number))
        with self.assertRaises(ValueError):
            lower_switches(sample([(100, 30, 0, 0)]))

    def test_overlong_branch_fails(self):
        code = [(61, 32767, 0, 0), (98, 28, 1, 0), (103, 29, 1, 0)]
        with self.assertRaisesRegex(ValueError, "16-bit"):
            lower_switches(sample(code + [(0, 0, 0, 0)] * 32765))
