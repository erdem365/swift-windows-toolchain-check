# swift-windows-toolchain-check

Minimal, generic Swift programs used to check that a Swift toolchain works on a GitHub-hosted Windows runner:
toolchain version, debug and release builds, a small Foundation program, the DLLs a built executable depends on,
static linking of the Swift standard library, and the `package` access level.

The workflow runs only when started by hand (`workflow_dispatch`) on the standard `windows-2025` runner. Results are
in the workflow logs. Note: `windows-2025` is Windows Server 2025, not Windows 11.
