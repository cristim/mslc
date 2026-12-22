// EXPECT error (one template with two different annotations; the specification does not say which one wins)
#include <metal_stdlib>
using namespace metal;
template <typename T> [[user_annotation("first"), kernel]] void k(device T* x [[buffer(0)]]);
template <typename T> [[user_annotation("second"), kernel]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[host_name("k_int")]] kernel void k(device int*);
