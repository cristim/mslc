// MSL 2.7, table 2.6 names these types in namespace metal: a class template of the same name, declared
// without a using-directive, is the user's own struct.
#include <metal_stdlib>
template <typename T> struct rgba8unorm { T v; T w; };
static_assert(sizeof(rgba8unorm<metal::half4>) == 16, "the user's struct");
kernel void pixel_types_user_template(device rgba8unorm<metal::half4> *p [[buffer(0)]]) {
    p[1] = p[0];
    p[2].v = p[0].v;
    p[2].w = p[1].w * 2.0h;
}
// EXPECT: valid
// DISASM: ArrayStride 16
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 1 Offset 8
