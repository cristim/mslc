// EXPECT: valid
// Local references and pointers into an argument buffer are other names for the place.
// DISASM: OpImageFetch
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> t; float k; };
struct Bar { Foo a; Foo b; };
kernel void k(constant Bar &x [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    constant Bar &whole = x;
    constant Foo &f = whole.b;
    constant Foo *p = &x.a;
    constant Foo *q = p;
    o[0] = f.t.read(uint2(0)) * f.k + p->t.read(uint2(0)) * (*p).k + q[0].t.read(uint2(0));
}
