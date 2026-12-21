namespace ecosystem_release_core;

import std;

inline fn valid_tag_match(tag_ver: i64, manifest_ver: i64) -> bool {
    return tag_ver > 0 && tag_ver == manifest_ver;
}
