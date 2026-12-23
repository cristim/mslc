// EXPECT: error the texture index 0 is used by more than one parameter
// MSL specification 5.2.1: two members, one index.
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> a [[texture(0)]]; };
struct Bar { Foo x; Foo y; };

kernel void k(Bar b, device float4* o [[buffer(0)]])
{
	o[0] = b.x.a.read(uint2(0)) + b.y.a.read(uint2(0));
}
