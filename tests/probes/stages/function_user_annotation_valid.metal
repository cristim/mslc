// EXPECT: valid
// MSL 4.1 section 5.1.12: [[user_annotation("x")]] on a kernel, vertex or fragment function is in its reflection
// entry, and a function without it has no such field.
// REFLECT: "user_annotation": "basecase"
// REFLECT: "user_annotation": "vertex \"note\" joined"
// REFLECT: "user_annotation": "shading"
// REFLECT-COUNT: 3 "user_annotation"
// REFLECT: "name": "renamed"
#include <metal_stdlib>
using namespace metal;
#define NOTE "vertex \"note\""
[[user_annotation("basecase"), kernel]] void funcB(device int* d [[buffer(0)]]) { d[0] = 1; }
kernel void plain(device int* d [[buffer(0)]]) { d[0] = 2; }
[[user_annotation(NOTE " joined")]] vertex float4 v() { return float4(0.0f); }
[[host_name("renamed")]] [[user_annotation("shading")]] fragment float4 f() { return float4(1.0f); }
