// EXPECT: valid
// MSL specification 2.12.2 and 5.2.1: a struct of textures passed by value, each member at its own index.
// REFLECT: "kind": "Texture", "metal_index": 3
// REFLECT: "param_index": 1, "name": "f.b"
// DISASM: OpImageFetch
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> a [[texture(2)]]; depth2d<float> b [[texture(3)]]; };

kernel void k(Foo f, device float* o [[buffer(0)]], uint g [[thread_position_in_grid]])
{
	o[g] = f.a.read(uint2(g)).x + f.b.read(uint2(g));
}
