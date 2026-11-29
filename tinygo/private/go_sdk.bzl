"""Go SDK selection for TinyGo actions."""

load("@rules_go//go:def.bzl", "GoSDK")

def _exec_go_sdk_impl(ctx):
    return [ctx.toolchains["@rules_go//go:toolchain"].sdk]

exec_go_sdk = rule(
    implementation = _exec_go_sdk_impl,
    doc = """Forwards the Go SDK that rules_go resolves for the current configuration.

tinygo_binary depends on this target in the exec configuration so rules_go
selects a registered Go toolchain rather than a hardcoded repository. The
forwarded SDK matches the execution platform Bazel chooses for this target.
With a single execution platform that is the platform the TinyGo action runs
on, but with multiple execution platforms of different OS or CPU the two can
differ.
""",
    toolchains = ["@rules_go//go:toolchain"],
    provides = [GoSDK],
)
