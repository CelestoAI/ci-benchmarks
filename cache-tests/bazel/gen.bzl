"""Generated C++ libraries: enough compile work that a remote cache hit is visible."""

load("@rules_cc//cc:defs.bzl", "cc_library", "cc_test")

def generated_libraries(count):
    """Declares `count` libraries, each built from a generated source file, and a test of each.

    Returns the library labels.
    """
    libs = []
    for i in range(count):
        name = "gen_" + ("00" + str(i))[-3:]
        native.genrule(
            name = name + "_src",
            outs = [name + ".cc", name + ".h"],
            cmd = "$(location //src:gen_source.sh) %d $(OUTS)" % i,
            tools = ["//src:gen_source.sh"],
        )
        cc_library(
            name = name,
            srcs = [name + ".cc"],
            hdrs = [name + ".h"],
            deps = ["//src:core"],
        )
        cc_test(
            name = name + "_test",
            srcs = ["//src:lib_test.cc"],
            local_defines = ["LIB_HEADER=\\\"%s.h\\\"" % name, "LIB_NS=" + name],
            deps = [":" + name],
            size = "small",
        )
        libs.append(":" + name)
    return libs
