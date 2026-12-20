import std;
import ecosystem_release from "..";

fn main() {
    let r = ecosystem_release::check_manifest(true, 10, 10, 99999, true);
    assert(r.ok && r.ready_to_publish);

    let no_tlc = ecosystem_release::check_manifest(true, 10, 10, 99999, false);
    assert(!no_tlc.ok && no_tlc.rc == 4);
    assert(ecosystem_release::release_diagnostic(no_tlc.rc) == "missing_tlc_verification_gate");

    let e1 = ecosystem_release::check_manifest(false, 10, 10, 99999, true);
    assert(!e1.ok && e1.rc == 1);
    let e2 = ecosystem_release::check_manifest(true, 9, 10, 99999, true);
    assert(!e2.ok && e2.rc == 2);
    let e3 = ecosystem_release::check_manifest(true, 10, 10, 0, true);
    assert(!e3.ok && e3.rc == 3);
    assert(ecosystem_release::release_diagnostic(0) == "ok");
    assert(ecosystem_release::release_diagnostic(1) == "dirty_worktree_blocked");
    assert(ecosystem_release::release_diagnostic(2) == "tag_manifest_version_mismatch");
    assert(ecosystem_release::release_diagnostic(3) == "missing_package_digest");
    print("E2E OK");
}
