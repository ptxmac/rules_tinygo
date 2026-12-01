"""Whether TinyGo actions strip debug information."""

StripInfo = provider(
    doc = "Whether to strip debug information.",
    fields = {"strip": "True if debug information should be stripped."},
)

def _strip_setting_impl(ctx):
    return [StripInfo(strip = ctx.attr.value)]

strip_setting = rule(
    implementation = _strip_setting_impl,
    doc = "Forwards a boolean value chosen with select() as StripInfo.",
    attrs = {"value": attr.bool(mandatory = True)},
    provides = [StripInfo],
)
