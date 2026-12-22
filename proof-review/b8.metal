// EXPECT valid with Aligned 2 on every ushort load and store, and member offsets 0, 2, 4, 8
#include <metal_stdlib>
using namespace metal;
struct S { bfloat a; bfloat b; bfloat c; float d; };
kernel void k(device S* s [[buffer(0)]], device bfloat* b [[buffer(1)]], constant bfloat& r [[buffer(2)]]) {
    S t = s[0]; t.b = r; s[1] = t; s[2].c = b[1]; b[3] = s[2].a;
    static_assert(sizeof(S) == 12 && alignof(bfloat) == 2 && sizeof(bfloat) == 2, "layout");
}
