// EXPECT: valid
// MSL specification 2.12.2: structs of resources nest; the nested members keep their attributes.
// REFLECT: "name": "b.f.a"
// REFLECT: "kind": "Sampler", "metal_index": 1
// DISASM: OpImageSampleExplicitLod
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> a [[texture(0)]]; };
struct Bar { Foo f; sampler s [[sampler(1)]]; };

kernel void k(device float* o [[buffer(0)]], Bar b, uint g [[thread_position_in_grid]])
{
	o[g] = b.f.a.sample(b.s, float2(0), level(0)).x + b.f.a.get_width();
}
