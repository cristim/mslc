// EXPECT: valid
// MSL specification 2.12.2: a texture_buffer member, and a texture written through the struct inside a helper.
// REFLECT: "kind": "TextureBuffer", "metal_index": 0
// REFLECT: "name": "f.out"
// DISASM: OpImageWrite
#include <metal_stdlib>
using namespace metal;
struct Foo { texture_buffer<float> in [[texture(0)]]; texture2d<float, access::write> out [[texture(1)]]; };

static void copy_one(Foo f, uint i) { f.out.write(f.in.read(i), uint2(i, 0)); }

kernel void k(Foo f, uint g [[thread_position_in_grid]])
{
	copy_one(f, g);
}
