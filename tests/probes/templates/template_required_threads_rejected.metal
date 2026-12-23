// EXPECT: error attribute "required_threads_per_threadgroup" on an entry-point template is not lowered
// MSL 4.1 section 5.1.3. Not lowered on a template.
#include <metal_stdlib>
using namespace metal;
template <typename T> [[kernel, required_threads_per_threadgroup(4, 1, 1)]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
