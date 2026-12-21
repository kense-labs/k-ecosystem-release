namespace ecosystem_release;

import std;
import .internal.ecosystem_release_core;

struct ReleaseCheck {
    ok:               bool = false,
    rc:               i64  = 0,
    ready_to_publish: bool = false,
}

inline fn release_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "dirty_worktree_blocked"; }
    if rc == 2 { return "tag_manifest_version_mismatch"; }
    if rc == 3 { return "missing_package_digest"; }
    return "missing_tlc_verification_gate";
}

inline fn check_manifest(clean_tree: bool, tag_ver: i64, manifest_ver: i64, digest_hash: i64, tlc_passed: bool) -> ReleaseCheck {
    if !clean_tree {
        return ReleaseCheck { ok: false, rc: 1, ready_to_publish: false };
    }
    if !ecosystem_release_core::valid_tag_match(tag_ver, manifest_ver) {
        return ReleaseCheck { ok: false, rc: 2, ready_to_publish: false };
    }
    if digest_hash <= 0 {
        return ReleaseCheck { ok: false, rc: 3, ready_to_publish: false };
    }
    if !tlc_passed {
        return ReleaseCheck { ok: false, rc: 4, ready_to_publish: false };
    }
    return ReleaseCheck { ok: true, rc: 0, ready_to_publish: true };
}
