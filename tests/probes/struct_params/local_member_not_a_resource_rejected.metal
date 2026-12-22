// EXPECT: error and is assigned something that is not one
// A member of a local struct of textures is bound to a texture, not to another type.
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> a; };

kernel void k(texture2d<float> t, sampler s, device float4* o [[buffer(0)]])
{
	Foo f;
	f.a = s;
	o[0] = f.a.read(uint2(0));
}
