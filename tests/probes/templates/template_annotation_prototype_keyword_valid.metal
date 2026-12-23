// EXPECT: valid
// MSL 4.1 section 5.1.12: a prototype annotation with the stage as a keyword, and one written after the definition.
// REFLECT-COUNT: 1 "user_annotation": "before"
// REFLECT-COUNT: 1 "user_annotation": "after"
#include <metal_stdlib>
using namespace metal;
template <typename T> [[user_annotation("before")]] kernel void k(device T* x [[buffer(0)]]);
template <typename T> kernel void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[host_name("k_int")]] kernel void k(device int*);
template <typename T> kernel void m(device T* x [[buffer(0)]]) { x[0] = T(2); }
template <typename T> [[user_annotation("after"), kernel]] void m(device T* x [[buffer(0)]]);
template [[host_name("m_int")]] kernel void m(device int*);
