// EXPECT: valid
// MSL 4.1 section 5.1.12: a definition that renames a parameter is the same template, and takes the annotation.
// REFLECT-COUNT: 1 "user_annotation": "P"
#include <metal_stdlib>
using namespace metal;
template <typename T> [[user_annotation("P"), kernel]] void k(device T* x [[buffer(0)]]);
template <typename T> kernel void k(device T* value [[buffer(0)]]) { value[0] = T(1); }
template [[host_name("k_int")]] kernel void k(device int*);
