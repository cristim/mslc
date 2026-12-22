// EXPECT: valid
// DISASM: OpDemoteToHelperInvocation
// DISASM-MATCH: OpReturnValue %float_0(_[0-9]+)?[^_x0-9]
// DISASM-MATCH: OpConstantNull %_struct_[0-9]+
// DISASM-NOT: OpUndef
// DISASM-NOT: OpUnreachable
//
// A value-returning helper may end in discard_fragment(): the fragment runs on past it (MSL
// 6.11.1.3), off the end of the helper, so that path returns zero and must not be
// OpUnreachable. The auto form deduces its type from the other return.
#include <metal_stdlib>
using namespace metal;
float keep(float x) { if (x > 0.5f) { return x; } discard_fragment(); }
auto keepAuto(float x) { if (x > 0.5f) { return x; } discard_fragment(); }
struct S { float a; uint b; };
S keepStruct(float x) { if (x > 0.5f) { S s; s.a = x; s.b = 1u; return s; } discard_fragment(); }
fragment float4 fs(float4 p [[position]]) { return float4(keep(p.x), keepAuto(p.y), keepStruct(p.z).a, 1.0); }
