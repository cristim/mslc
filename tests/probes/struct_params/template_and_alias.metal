// EXPECT: valid
// MSL specification 2.12.2: a struct template instance, named by an alias, is a struct of resources too.
// REFLECT: "name": "m.color"
// REFLECT: "kind": "Sampler", "metal_index": 0
// DISASM: OpImageSampleImplicitLod
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Material { texture2d<T> color [[texture(0)]]; sampler s [[sampler(0)]]; };
using FloatMaterial = Material<float>;

static float4 look(FloatMaterial m, float2 at) { return m.color.sample(m.s, at); }

fragment float4 f(float4 p [[position]], FloatMaterial m)
{
	return look(m, p.xy);
}
