# TinyGo rules for Bazel

> [!caution]
> EXPERIMENTAL

Bazel rules for building Go code with [TinyGo](https://tinygo.org/)

## Installation

Add to your `MODULE.bazel`, using the version from the
[latest release](https://github.com/ptxmac/rules_tinygo/releases):

```starlark
bazel_dep(name = "rules_go", version = "0.65.0")
bazel_dep(name = "rules_tinygo", version = "<version>")

go_sdk = use_extension("@rules_go//go:extensions.bzl", "go_sdk")
go_sdk.download(version = "1.27.4")
```

`tinygo_binary` uses the Go SDK from the rules_go toolchain, so rules_go must be
set up with an SDK that the TinyGo version supports

rules_tinygo registers default TinyGo and Binaryen toolchains for
`darwin-arm64`, `linux-amd64` and `linux-arm64`. To pick another supported
version (see `tinygo/private/versions.bzl` and `binaryen/private/versions.bzl`):

```starlark
tinygo = use_extension("@rules_tinygo//tinygo:extensions.bzl", "tinygo")
tinygo.toolchain(tinygo_version = "0.45.0")

binaryen = use_extension("@rules_tinygo//binaryen:extensions.bzl", "binaryen")
binaryen.toolchain(binaryen_version = "134.a")
```

## Usage

```starlark
load("@rules_go//go:def.bzl", "go_library")
load("@rules_tinygo//tinygo:defs.bzl", "tinygo_binary")

go_library(
    name = "hello_lib",
    srcs = ["main.go"],
    importpath = "example.com/hello",
)

tinygo_binary(
    name = "hello",
    out = "hello.wasm",
    embed = [":hello_lib"],
    target = "wasip1",
)
```

See [docs/rules.md](docs/rules.md) for the full API, and `e2e/smoke` for a
working example module
