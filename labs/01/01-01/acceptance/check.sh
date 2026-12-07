#!/bin/sh
set -eu

cd "$(dirname "$0")/../src"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

# 只在临时副本中公开函数指针，保留学习者的函数可见性。
cat lib.rs > "$scratch/submission.rs"
printf '\npub const QUANTIZE_UNDER_TEST: fn(i32) -> Option<u8> = quantize;\n' >> "$scratch/submission.rs"

# 从 src 读取标准输入，使库中相对路径的模块仍能正常解析。
rustc --edition=2024 --crate-name submission --crate-type=rlib \
    -o "$scratch/libsubmission.rlib" - < "$scratch/submission.rs"
rustc --edition=2024 --test ../acceptance/quantize.rs \
    --extern "submission=$scratch/libsubmission.rlib" -o "$scratch/acceptance"
"$scratch/acceptance"
