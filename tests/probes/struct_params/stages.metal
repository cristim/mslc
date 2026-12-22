// EXPECT: valid
// MSL specification 2.12.2: vertex and fragment functions take structs of resources as well as kernels do.
// REFLECT: "name": "v.positions"
// REFLECT: "name": "m.color"
// DISASM: OpEntryPoint Vertex
// DISASM: OpEntryPoint Fragment
#include <metal_stdlib>
using namespace metal;
struct Vertices { const device float4* positions [[buffer(0)]]; texture2d<float> heights [[texture(0)]]; };
struct Material { texture2d<float> color [[texture(0)]]; sampler linear [[sampler(0)]]; };
struct VOut { float4 position [[position]]; };

vertex VOut v_main(Vertices v, uint i [[vertex_id]])
{
	VOut o;
	o.position = v.positions[i] + v.heights.read(uint2(i, 0));
	return o;
}

fragment float4 f_main(float4 p [[position]], Material m)
{
	return m.color.sample(m.linear, p.xy);
}
