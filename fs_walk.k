namespace fs_walk;

import std;
import os;

inline fn walk_diagnostic(root: const u8[:], depth: i64) -> const u8[:] {
    if depth < 0 || depth > 64 { return "invalid depth"; }
    if contains(root, 0) || stat_kind(root, false) != 2 { return "invalid root"; }
    return "";
}
recursive fn visit(root: const u8[:], depth: i64, out: u8[>..]&) -> bool {
    var names: u8[..16384] = ""; { var tmp: u8[>..] = []; if !list_dir(root, tmp) || tmp.len > 16384 { return false; } names = tmp[..]; }
    var pos = 0;
    for i in names.len { if names[i] == '\n' {
        var path: u8[..4095] = ""; { let tmp = str(root, "/", names[pos..i]); if tmp.len > 4095 { return false; } path = tmp[..]; } pos = i + 1;
        let kind = stat_kind(path, false); if kind == 0 { return false; }
        format(out, path, "\n");
        if depth > 0 && kind == 2 && !visit(path, depth - 1, out) { return false; }
    } }
    return true;
}
inline fn walk_tree(root: const u8[:], depth: i64, out: u8[>..]&) -> bool {
    if walk_diagnostic(root, depth).len != 0 { return false; }
    var tmp: u8[>..] = []; if !visit(root, depth, tmp) { return false; }
    out.append(tmp); return true;
}
