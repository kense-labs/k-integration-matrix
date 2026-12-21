namespace integration_matrix_core;
import std;

inline fn valid_room_id(r: const u8[:]) -> bool {
    if r.len < 5 || r[0] != 33 { return false; } // '!'
    var col: i64 = -1;
    for i in 1..r.len { if r[i] == 58 { col = i; break; } }
    return col > 1 && col + 1 < r.len;
}
