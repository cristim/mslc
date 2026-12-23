// EXPECT: valid
// MSL 5.8.1.4, issue #528: an initialiser that folds is an ordinary index, whatever its untaken arm names.
// REFLECT: "kind": "Buffer", "metal_index": 3
// REFLECT-NOT: metal_index_constant
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
constant int n = true ? 3 : a;
kernel void k(device int *o [[buffer(n)]]) { o[0] = 1; }
