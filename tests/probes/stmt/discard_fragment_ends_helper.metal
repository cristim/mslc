// EXPECT: valid
// DISASM: OpDemoteToHelperInvocation
// DISASM-MATCH: OpReturnValue
// DISASM-MATCH: OpUndef %float
// DISASM-NOT: OpUnreachable
//
// A value-returning helper may end in discard_fragment(): the fragment runs on past it (MSL
// 6.11.1.3), off the end of the helper, so that path returns an undefined value and must not be
// OpUnreachable. The auto form deduces its type from the other return.
#include <metal_stdlib>
using namespace metal;
float keep(float x) { if (x > 0.5f) { return x; } discard_fragment(); }
auto keepAuto(float x) { if (x > 0.5f) { return x; } discard_fragment(); }
fragment float4 fs(float4 p [[position]]) { return float4(keep(p.x), keepAuto(p.y), 0.0, 1.0); }
