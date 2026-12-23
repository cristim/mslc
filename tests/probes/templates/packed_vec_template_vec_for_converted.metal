// EXPECT: valid
// A packed vector converted to float3 is not packed and chooses f(vec<T, N>), as on Apple.
// DISASM-MATCH: OpConstant %int 1111
// DISASM-NOT: OpConstant %int 2222
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
kernel void k(device int* o [[buffer(0)]], device const packed_float3* p [[buffer(1)]]) { o[0] = f(float3(p[0])); }
