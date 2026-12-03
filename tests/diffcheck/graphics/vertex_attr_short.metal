// RUN: vertex=vs fragment=fs cases=3
// DIFFCHECK-POSITION: pos
// Scalar and vector short and ushort stage_in attributes: mslc reads them as the 32-bit int and uint
// components Vulkan makes of the 16-bit formats and narrows them back, sign- or zero-extending as the type says,
// while both hosts feed the same 16-bit vertex format bytes.
#include <metal_stdlib>
using namespace metal;
struct VIn {
	float2 pos [[attribute(0)]];
	short s1 [[attribute(1)]];
	short2 s2 [[attribute(2)]];
	short4 s4 [[attribute(3)]];
	ushort u1 [[attribute(4)]];
	ushort3 u3 [[attribute(5)]];
};
struct VOut { float4 pos [[position]]; int4 a [[flat]]; uint4 b [[flat]]; };
vertex VOut vs(VIn in [[stage_in]]) {
	VOut o;
	o.pos = float4(in.pos, 0.5f, 1.0f);
	o.a = int4(int(in.s1), int(in.s2.x), int(in.s2.y), int(in.s4.w)) + int4(int3(in.s4.xyz), 0);
	o.b = uint4(uint(in.u1), uint3(in.u3));
	return o;
}
fragment uint4 fs(VOut in [[stage_in]]) { return uint4(in.a) ^ in.b; }
