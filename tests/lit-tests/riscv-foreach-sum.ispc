// Test basic foreach loop with array addition for RISC-V target

// RUN: %{ispc} --target=rvv-x4 --arch=riscv64 --target-os=linux --cpu=spacemit-x60 --emit-asm %s -o - | FileCheck --check-prefix CHECK-X4 %s
// RUN: %{ispc} --target=rvv-x4 --arch=riscv64 --target-os=linux --cpu=generic-rv64gcv --emit-asm %s -o - | FileCheck --check-prefix CHECK-X4 %s
// RUN: %{ispc} --target=rvv-x4 --arch=riscv64 --target-os=linux --emit-asm %s -o - | FileCheck --check-prefix CHECK-X4 %s

// REQUIRES: RISCV_ENABLED && LINUX_ENABLED

// CHECK-LABEL: simple_sum___un_3C_unf_3E_un_3C_unf_3E_un_3C_unf_3E_uni:
// CHECK-X4: vsetivli
// CHECK-X4: vle32.v
// CHECK-X4: vle32.v
// CHECK-X4: vfadd.vv
// CHECK-X4: vse32.v

export void simple_sum(uniform float a[], uniform float b[], uniform float result[], uniform int count) {
    foreach (i = 0 ... count) {
        result[i] = a[i] + b[i];
    }
}
