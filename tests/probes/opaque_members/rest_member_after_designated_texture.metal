// EXPECT: valid
// The value after a designated texture is the member after the texture, not the first one left without it.
// DISASM-CAPTURE: %int_3[^%]+(%[0-9]+) = OpLoad %float %[0-9]+ Aligned 4
// DISASM-MATCH-CAPTURED: = OpCompositeConstruct %_struct_[0-9]+ %float_0[_0-9]* $1
#include <metal_stdlib>
using namespace metal;
struct S { float first; texture2d<float> tex; float last; };
kernel void k(device float* o [[buffer(0)]], texture2d<float> tex [[texture(0)]]) {
	S s{.tex = tex, o[3]};
	o[0] = s.first + s.last * 2 + float(s.tex.get_width());
}
