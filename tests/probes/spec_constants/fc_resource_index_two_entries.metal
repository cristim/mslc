// EXPECT: valid
// MSL 5.8.1.4, issue #528: each entry point lists the constants of its own indices, though nothing reads them.
// REFLECT-COUNT: 1 "metal_index_constant": { "spec_id": 65536, "offset": 0 }
// REFLECT-COUNT: 1 "metal_index_constant": { "spec_id": 65537, "offset": 0 }
// REFLECT-COUNT: 1 { "name": "a", "type": "int"
// REFLECT-COUNT: 1 { "name": "b", "type": "int"
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
constant int b [[function_constant(1)]];
kernel void first(device int *o [[buffer(a)]]) { o[0] = 1; }
kernel void second(device int *o [[buffer(b)]]) { o[0] = 2; }
