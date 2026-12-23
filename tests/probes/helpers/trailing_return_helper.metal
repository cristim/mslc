// EXPECT: valid
// DISASM-MATCH: OpConvertFToS %int
// DISASM-MATCH: OpFunctionCall %int
// DISASM-MATCH: OpFunctionCall %v2float
//
// A trailing return type ([dcl.fct]/2) on helpers: the return converts to it, a prototype may spell it either
// way, and a struct or vector may be named there.
#include <metal_stdlib>
using namespace metal;
struct P { float a; };
auto later(int x) -> float2;
static inline auto cut(float x) -> int { return x; }
auto wrap(float x) -> P { P p; p.a = x; return p; }
float2 later(int x) { return float2(x, x); }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = cut(float(i) * 1.5f) + later(int(i)).y + wrap(1.0f).a; }
