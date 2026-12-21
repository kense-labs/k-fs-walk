namespace fs_walk;

import std;
import os;

inline fn walk_diagnostic(root: const u8[:], depth: i64) -> const u8[:] {
    if depth < 0 || depth > 64 { return "invalid depth"; }
    if contains(root, 0) || stat_kind(root, false) != 2 { return "invalid root"; }
    return "";
}

recursive fn visit_filtered(root: const u8[:], depth: i64, want_kind: i32, out: u8[>..]&) -> bool {
    var names: u8[..16384] = "";
    {
        var tmp: u8[>..] = [];
        if !list_dir(root, tmp) || tmp.len > 16384 { return false; }
        names = tmp[..];
    }
    var path: u8[..4095] = "";
    var pos = 0;
    let n = names.len;
    for i in n {
        if names[i] == '\n' {
            {
                let tmp = str(root, "/", names[pos..i]);
                if tmp.len > 4095 { return false; }
                path = tmp[..];
            }
            pos = i + 1;
            let kind = stat_kind(path, false);
            if kind == 0 { return false; }
            if want_kind == 0 || kind == want_kind {
                out.append(path);
                out.push('\n');
            }
            if depth > 0 && kind == 2 && !visit_filtered(path, depth - 1, want_kind, out) { return false; }
        }
    }
    return true;
}

inline fn walk_tree(root: const u8[:], depth: i64, out: u8[>..]&) -> bool {
    if walk_diagnostic(root, depth).len != 0 { return false; }
    var tmp: u8[>..] = [];
    if !visit_filtered(root, depth, 0, tmp) { return false; }
    out.append(tmp);
    return true;
}

inline fn walk_files(root: const u8[:], depth: i64, out: u8[>..]&) -> bool {
    if walk_diagnostic(root, depth).len != 0 { return false; }
    var tmp: u8[>..] = [];
    if !visit_filtered(root, depth, 1, tmp) { return false; }
    out.append(tmp);
    return true;
}

inline fn walk_dirs(root: const u8[:], depth: i64, out: u8[>..]&) -> bool {
    if walk_diagnostic(root, depth).len != 0 { return false; }
    var tmp: u8[>..] = [];
    if !visit_filtered(root, depth, 2, tmp) { return false; }
    out.append(tmp);
    return true;
}

recursive fn visit_count(root: const u8[:], depth: i64) -> i64 {
    var names: u8[..16384] = "";
    {
        var tmp: u8[>..] = [];
        if !list_dir(root, tmp) || tmp.len > 16384 { return -1; }
        names = tmp[..];
    }
    var path: u8[..4095] = "";
    var count: i64 = 0;
    var pos = 0;
    let n = names.len;
    for i in n {
        if names[i] == '\n' {
            {
                let tmp = str(root, "/", names[pos..i]);
                if tmp.len > 4095 { return -1; }
                path = tmp[..];
            }
            pos = i + 1;
            let kind = stat_kind(path, false);
            if kind == 0 { return -1; }
            count += 1;
            if depth > 0 && kind == 2 {
                let sub = visit_count(path, depth - 1);
                if sub < 0 { return -1; }
                count += sub;
            }
        }
    }
    return count;
}

inline fn count_entries(root: const u8[:], depth: i64) -> i64 {
    if walk_diagnostic(root, depth).len != 0 { return -1; }
    return visit_count(root, depth);
}

recursive fn visit_size(root: const u8[:], depth: i64) -> i64 {
    var names: u8[..16384] = "";
    {
        var tmp: u8[>..] = [];
        if !list_dir(root, tmp) || tmp.len > 16384 { return -1; }
        names = tmp[..];
    }
    var path: u8[..4095] = "";
    var total: i64 = 0;
    var pos = 0;
    let n = names.len;
    for i in n {
        if names[i] == '\n' {
            {
                let tmp = str(root, "/", names[pos..i]);
                if tmp.len > 4095 { return -1; }
                path = tmp[..];
            }
            pos = i + 1;
            let kind = stat_kind(path, false);
            if kind == 0 { return -1; }
            if kind == 1 {
                let sz = stat_size(path, false);
                if sz < 0 { return -1; }
                total += sz;
            } else if depth > 0 && kind == 2 {
                let sub = visit_size(path, depth - 1);
                if sub < 0 { return -1; }
                total += sub;
            }
        }
    }
    return total;
}

inline fn total_size(root: const u8[:], depth: i64) -> i64 {
    if walk_diagnostic(root, depth).len != 0 { return -1; }
    return visit_size(root, depth);
}
