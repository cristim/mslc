// EXPECT: error no definition is spelled the same way
// MSL 4.1 section 5.1.12. The prototype annotation would otherwise be lost: the definition renames a parameter.
#include <metal_stdlib>
using namespace metal;
template <typename T> [[user_annotation("P"), kernel]] void k(device T* x [[buffer(0)]]);
template <typename T> kernel void k(device T* value [[buffer(0)]]) { value[0] = T(1); }
template [[host_name("k_int")]] kernel void k(device int*);
