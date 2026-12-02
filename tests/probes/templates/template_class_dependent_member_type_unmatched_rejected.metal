// EXPECT: error is declared and not defined, and no specialization matches
// Refs #416: a member type of an instance no specialization defines is an error once T is deduced.
#include <metal_stdlib>
using namespace metal;
template <typename V> struct Traits;
template <> struct Traits<float4> { typedef float Component; };
template <typename V> typename Traits<V>::Component first(V v) { return v.x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = first(float3(1.0f)); }
