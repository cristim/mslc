// EXPECT: valid
// Prototype and definition name the parameter differently and carry the same annotation, so nothing is lost.
// REFLECT: "user_annotation": "P"
#include <metal_stdlib>
using namespace metal;
template <typename T> [[user_annotation("P")]] kernel void k(device T* x [[buffer(0)]]);
template <typename T> [[user_annotation("P")]] kernel void k(device T* value [[buffer(0)]]) { value[0] = T(1); }
template [[host_name("k_int")]] kernel void k<int>(device int*);
