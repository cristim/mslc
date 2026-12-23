// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
// DISASM-MATCH: OpFunctionCall %int
// DISASM-MATCH: OpFMul %float
// DISASM-MATCH: OpIMul %int
//
// Trailing return types on function templates, one instance per type: T, and decltype of two parameters.
#include <metal_stdlib>
using namespace metal;
template <typename T> auto mul(T a, T b) -> decltype(a * b) { return a * b; }
template <typename T> inline auto keep(T a) -> T { return a; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = keep(mul(float(i), 2.5f)) + float(keep<int>(mul(int(i), 3))); }
