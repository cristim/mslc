// EXPECT: error is declared with two different [[user_annotation]] strings
// MSL 4.1 section 5.1.12 does not say which would hold.
#include <metal_stdlib>
using namespace metal;
template <typename T> [[user_annotation("first"), kernel]] void k(device T* x [[buffer(0)]]);
template <typename T> [[user_annotation("second"), kernel]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[host_name("k_int")]] kernel void k(device int*);
