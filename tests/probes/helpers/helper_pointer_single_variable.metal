// EXPECT: valid
// DISASM-NOT: OpCopyMemory
//
// MSL 4.3, 4.4: a helper takes a thread or threadgroup pointer to a whole scalar, vector or struct variable,
// two different ones, on to a nested helper, and a struct member by copy in and out.
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; };
void add(thread float* p, float v) { *p += v; }
void nested(thread float* p) { add(p, 1.0f); p[0] += 1.0f; }
void fill(thread S* s) { s->a = 1.0f; add(&s->b, 2.0f); }
void wide(thread float4* v) { v->x = 2.0f; (*v).y = 3.0f; }
void shared_add(threadgroup float* p) { *p += 1.0f; }
kernel void helper_pointer_single_variable(device float* out [[buffer(0)]])
{
    float x = 1.0f, y = 2.0f;
    float4 v = float4(0.0f);
    S s = { 0.0f, 0.0f };
    threadgroup float t;
    add(&x, 1.0f);
    add(&y, x);
    nested(&x);
    nested(&s.a);
    fill(&s);
    wide(&v);
    shared_add(&t);
    out[0] = x + y + s.a + s.b + v.x + v.y + t;
}
