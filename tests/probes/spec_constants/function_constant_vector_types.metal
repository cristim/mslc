// EXPECT: valid
// DISASM-MATCH: OpSpecConstantComposite %v2bool
// DISASM-MATCH: OpSpecConstantComposite %v3bool
// DISASM-MATCH: OpSpecConstantComposite %v4char
// DISASM-MATCH: OpSpecConstantComposite %v2uchar
// DISASM-MATCH: OpSpecConstantComposite %v3short
// DISASM-MATCH: OpSpecConstantComposite %v4ushort
// DISASM-MATCH: OpSpecConstantComposite %v2int
// DISASM-MATCH: OpSpecConstantComposite %v4uint
// DISASM-MATCH: OpSpecConstantComposite %v3half
// DISASM-MATCH: OpSpecConstantComposite %v4float
// DISASM-MATCH: OpDecorate %[^ ]+ SpecId 1048576
// DISASM-MATCH: OpDecorate %[^ ]+ SpecId 1048579
// DISASM-MATCH: OpDecorate %[^ ]+ SpecId 1048580
// DISASM-MATCH: OpDecorate %[^ ]+ SpecId 1310719
// REFLECT: { "name": "f4", "type": "float4", "index": 0, "spec_id": 1048576, "component_spec_ids": [1048576, 1048577, 1048578, 1048579], "defined_spec_id": 131072 }
// REFLECT: { "name": "h3", "type": "half3", "index": 1, "spec_id": 1048580, "component_spec_ids": [1048580, 1048581, 1048582], "defined_spec_id": 131073 }
// REFLECT: { "name": "b2", "type": "bool2", "index": 2,
// REFLECT: { "name": "b3", "type": "bool3", "index": 3,
// REFLECT: { "name": "c4", "type": "char4", "index": 4,
// REFLECT: { "name": "uc2", "type": "uchar2", "index": 5,
// REFLECT: { "name": "s3", "type": "short3", "index": 6,
// REFLECT: { "name": "us4", "type": "ushort4", "index": 7,
// REFLECT: { "name": "i2", "type": "int2", "index": 8,
// REFLECT: { "name": "u4", "type": "uint4", "index": 65535, "spec_id": 1310716, "component_spec_ids": [1310716, 1310717, 1310718, 1310719], "defined_spec_id": 196607 }
//
// MSL 5.8.1: a function constant may be a vector. SPIR-V specialization constants are scalars, so each
// component is one, with a SpecId of its own, and the vector is their composite. Read whole, by swizzle and
// by index.
#include <metal_stdlib>
using namespace metal;
constant float4 f4 [[function_constant(0)]];
constant half3 h3 [[function_constant(1)]];
constant bool2 b2 [[function_constant(2)]];
constant bool3 b3 [[function_constant(3)]];
constant char4 c4 [[function_constant(4)]];
constant uchar2 uc2 [[function_constant(5)]];
constant short3 s3 [[function_constant(6)]];
constant ushort4 us4 [[function_constant(7)]];
constant int2 i2 [[function_constant(8)]];
constant uint4 u4 [[function_constant(65535)]];
kernel void k(device float4* out [[buffer(0)]], const device uint* n [[buffer(1)]]) {
	out[0] = f4;
	out[1] = float4(float3(h3), f4[n[0]]);
	out[2] = float4(b2.x, b3[2], c4.w, uc2[1]);
	out[3] = float4(float3(s3.zyx), float(us4.y));
	out[4] = float4(float2(i2), float2(u4.xw));
}
