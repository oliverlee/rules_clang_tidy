"""
User setup functions for dependencies
"""

load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("@bazel_tools//tools/build_defs/repo:utils.bzl", "maybe")
load("//private:local_bazel_version.bzl", "local_bazel_version")
load("//private:local_workspace_directories.bzl", "local_workspace_directories")
load("//private:local_workspace_status.bzl", "local_workspace_status")

def rules_clang_tidy_dependencies():
    """Declares the external repositories needed by WORKSPACE-based consumers."""

    maybe(
        http_archive,
        name = "bazel_skylib",
        urls = [
            "https://mirror.bazel.build/github.com/bazelbuild/bazel-skylib/releases/download/1.7.1/bazel-skylib-1.7.1.tar.gz",
            "https://github.com/bazelbuild/bazel-skylib/releases/download/1.7.1/bazel-skylib-1.7.1.tar.gz",
        ],
        sha256 = "bc283cdfcd526a52c3201279cda4bc298652efa898b10b4db0837dc51652756f",
    )

    maybe(
        http_archive,
        name = "rules_shell",
        strip_prefix = "rules_shell-0.6.1",
        urls = [
            "https://mirror.bazel.build/github.com/bazelbuild/rules_shell/releases/download/v0.6.1/rules_shell-v0.6.1.tar.gz",
            "https://github.com/bazelbuild/rules_shell/releases/download/v0.6.1/rules_shell-v0.6.1.tar.gz",
        ],
        sha256 = "e6b87c89bd0b27039e3af2c5da01147452f240f75d505f5b6880874f31036307",
    )

    maybe(
        http_archive,
        name = "rules_cc",
        strip_prefix = "rules_cc-0.2.17",
        urls = [
            "https://github.com/bazelbuild/rules_cc/releases/download/0.2.17/rules_cc-0.2.17.tar.gz",
        ],
        sha256 = "283fa1cdaaf172337898749cf4b9b1ef5ea269da59540954e51fba0e7b8f277a",
    )

    maybe(
        http_archive,
        name = "bazel_features",
        strip_prefix = "bazel_features-1.38.0",
        urls = [
            "https://github.com/bazel-contrib/bazel_features/releases/download/v1.38.0/bazel_features-v1.38.0.tar.gz",
        ],
        sha256 = "07271d0f6b12633777b69020c4cb1eb67b1939c0cf84bb3944dc85cc250c0c01",
    )

    local_bazel_version(
        name = "local_bazel_version",
    )

    local_workspace_directories(
        name = "local_workspace_directories",
    )

    local_workspace_status(
        name = "local_clang_tidy_workspace_status",
    )

    # WORKSPACE consumers load bazel_features and rules_cc compatibility after
    # this macro, because those repositories do not exist until the macro runs.
