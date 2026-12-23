// EXPECT: valid
// Beside f(vec<T, N>), a packed argument chooses f(packed_vec<T, N>), as on Apple.
// DISASM-MATCH: OpConstant %int 2222
// DISASM-NOT: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
kernel void k(device int* o [[buffer(0)]], device const packed_float3* p [[buffer(1)]]) { o[0] = f(p[0]); }
