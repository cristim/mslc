// EXPECT: error attribute "visible" on an entry-point template is not lowered
// MSL 4.1 section 5.1.12. Only an annotation and the stage are read there.
#include <metal_stdlib>
using namespace metal;
template <typename T> [[kernel, visible]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
