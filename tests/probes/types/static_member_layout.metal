// EXPECT: valid
// A static member takes no space: the struct is its two fields, 8 bytes, and aggregate initialisation skips it.
// DISASM-MATCH: OpDecorate %_runtimearr__struct_[0-9]+ ArrayStride 8
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 4
// DISASM-NO-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset
// DISASM-MATCH: OpConstant %ulong 8
#include <metal_stdlib>
using namespace metal;
struct S {
	static constexpr constant int n = 3;
	float x;
	static constexpr constant float3 wide = float3(1.0f);
	int y;
};
kernel void m(device S* p [[buffer(0)]], device int* o [[buffer(1)]]) {
	S s = { 2.0f, 5 };
	p[0] = s;
	o[0] = int(sizeof(S));
}
