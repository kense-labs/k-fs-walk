import std;
import fs_walk from "..";
import os;

fn main() {
    let path = str("fixture-", random_seed());
    let sub = str(path, "/a"); let file = str(sub, "/b");
    assert(make_dir(path) && make_dir(sub) && write_file(file, "hello"));

    let link = str(path, "/z"); assert(symlink("a", link));
    var data: u8[>..] = []; assert(fs_walk::walk_tree(path, 5, data));
    let want = str(sub, "\n", file, "\n", link, "\n"); assert(data[..] == want[..]);
    var files: u8[>..] = []; assert(fs_walk::walk_files(path, 5, files) && files[..] == str(file, "\n")[..]);
    var dirs: u8[>..] = []; assert(fs_walk::walk_dirs(path, 5, dirs) && dirs[..] == str(sub, "\n")[..]);
    assert(fs_walk::count_entries(path, 5) == 3);
    assert(fs_walk::total_size(path, 5) == 5);
    assert(delete_file(link));
    assert(delete_file(file) && delete_dir(sub) && delete_dir(path));
    print("E2E OK");
}
