import std;
import fs_walk from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let path = str("fixture-", random_seed());
    let sub = str(path, "/a"); let file = str(sub, "/b");
    assert(make_dir(path) && make_dir(sub) && write_file(file, "1234"));

    for i in 69 {
        var out = str("seed");
        let ok = fs_walk::walk_tree(path, i - 2, out);
        var want = str("seed");
        if i >= 2 && i <= 66 {
            format(want, sub, "\n");
            if i > 2 { format(want, file, "\n"); }
        }
        law(i, i >= 2 && i <= 66, ok, out[..] == want[..]);
    }
    var files: u8[>..] = [];
    var dirs: u8[>..] = [];
    let ok_f = fs_walk::walk_files(path, 4, files);
    let ok_d = fs_walk::walk_dirs(path, 4, dirs);
    law(69, true, ok_f && ok_d, files[..] == str(file, "\n")[..] && dirs[..] == str(sub, "\n")[..] && fs_walk::count_entries(path, 4) == 2 && fs_walk::total_size(path, 4) == 4);
    assert(delete_file(file) && delete_dir(sub) && delete_dir(path));
}
