import std;
import ecosystem_release from "..";

fn main() {
    let r = ecosystem_release::check_manifest(true, 10, 10, 99999, true);
    assert(r.ok && r.ready_to_publish);

    let no_tlc = ecosystem_release::check_manifest(true, 10, 10, 99999, false);
    assert(!no_tlc.ok && no_tlc.rc == 4);
    assert(ecosystem_release::release_diagnostic(no_tlc.rc) == "missing_tlc_verification_gate");
    print("E2E OK");
}
