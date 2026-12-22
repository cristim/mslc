// EXPECT: valid
// DISASM-MATCH: OpFMul %float
// DISASM-MATCH: OpFAdd %half
// DISASM-NO-MATCH: OpSpecConstantOp %(float|half|v[0-9])
// REFLECT: { "name": "s", "type": "float", "index": 0, "spec_id": 65536, "defined_spec_id": 131072 }
// REFLECT: { "name": "n", "type": "int", "index": 1,
// REFLECT: { "name": "v", "type": "float2", "index": 2,
//
// MSL 5.8.1: float, half and vector program scope constants derived from function constants. An
// OpSpecConstantOp takes no floating-point operation in a shader, so they are computed where they are read,
// with the initialiser's own names: the local s of the kernel, which `s * 2.0f` cannot take, does not hide the
// function constant.
#include <metal_stdlib>
using namespace metal;
constant float s [[function_constant(0)]];
constant int n [[function_constant(1)]];
constant float2 v [[function_constant(2)]];
constant float kTable[2] = { 0.5f, 4.0f };
constant float t = s * 2.0f;
constant half h = half(t) + 1.0h;
constant int2 pair = int2(n, n + 1);
constant float2 w = v * t + kTable[1];
constant float4 four = { w.x, w.y, float(pair.y), is_function_constant_defined(v) ? v[1] : 3.0f };
constant float3 splat = float3(as_type<float>(n));
constant bool2 above = v > 1.0f;
kernel void k(device float4* out [[buffer(0)]]) {
	struct Local { float x; };
	Local s = { 5.0f };
	out[0] = float4(t, h, pair[1], w[n]) + s.x;
	out[1] = four + float4(splat, above.x);
}
