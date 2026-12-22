// EXPECT valid (the stage is in the second list; entry point "k")
#include <metal_stdlib>
using namespace metal;
template <typename T> [[maybe_unused]] [[kernel]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[kernel]] void k(device int*);
