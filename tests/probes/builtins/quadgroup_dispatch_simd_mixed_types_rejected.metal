// EXPECT: error has to be the same type as the function's other simdgroup attributes
// Apple: "expecting input declarations with matching types" (dispatch_simdgroups_per_threadgroup is in the simdgroup group).
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint ds [[dispatch_simdgroups_per_threadgroup]], ushort sl [[thread_index_in_simdgroup]]) { out[0] = ds + sl; }
