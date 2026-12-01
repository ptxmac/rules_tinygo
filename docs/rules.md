<!-- Generated with Stardoc: http://skydoc.bazel.build -->

Public API re-exports

<a id="tinygo_binary"></a>

## tinygo_binary

<pre>
load("@rules_tinygo//tinygo:defs.bzl", "tinygo_binary")

tinygo_binary(<a href="#tinygo_binary-name">name</a>, <a href="#tinygo_binary-embed">embed</a>, <a href="#tinygo_binary-mod">mod</a>, <a href="#tinygo_binary-sum">sum</a>, <a href="#tinygo_binary-kwargs">**kwargs</a>)
</pre>

Builds a TinyGo binary.

When `embed` is set, a hidden `go_path` target materializes the embedded
libraries and their transitive dependencies. TinyGo builds from that tree in
GOPATH mode without `go.mod` or network access.

Module-mode builds using `importpath`, `mod`, `sum`, and `package_dir` are
deprecated. To migrate, declare the main package as a `go_library` with its
`deps`, pass it in `embed`, and remove those attributes.

Debug information is stripped with `-no-debug` when `--strip=always`, or
when `--strip=sometimes` in `fastbuild` mode, which are Bazel's defaults.
Pass `-c dbg`, `-c opt`, or `--strip=never` to keep debug information.


**PARAMETERS**


| Name  | Description | Default Value |
| :------------- | :------------- | :------------- |
| <a id="tinygo_binary-name"></a>name |  Target name.   |  none |
| <a id="tinygo_binary-embed"></a>embed |  go_library targets to embed, like go_binary.   |  `None` |
| <a id="tinygo_binary-mod"></a>mod |  Deprecated: use embed. go.mod label for module-mode importpath builds. Ignored when embed is set.   |  `None` |
| <a id="tinygo_binary-sum"></a>sum |  Deprecated: use embed. Optional go.sum label for module-mode importpath builds. Ignored when embed is set.   |  `None` |
| <a id="tinygo_binary-kwargs"></a>kwargs |  Remaining attributes passed to the underlying tinygo_binary rule.   |  none |


