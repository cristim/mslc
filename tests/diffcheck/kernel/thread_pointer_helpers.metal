// RUN: grid=64 local=16 cases=3
// Thread pointers to single variables, members and array elements, as locals and helper arguments (MSL 4.3, 4.4).
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; };
void add(thread float* p, float v) { *p += v; }
void nested(thread float* p) { add(p, 1.0f); }
float walk(thread float* p) { p += 1; float a = *p++; return a + p[0] * 2.0f + p[-1]; }
void fill(thread S* s, float v) { s->a = v; add(&s->b, v); }
void addAfter(float v, thread float* p) { *p += v; }
void addBefore(thread float* p, float v) { *p += v; }
kernel void thread_pointer_helpers(device float* out [[buffer(0)]], const device float* in [[buffer(1)]],
    uint g [[thread_position_in_grid]])
{
    float x = in[g], y = in[g] * 0.5f;
    float a[4] = { in[g], 2.0f, 3.0f, 4.0f };
    S s = { 0.0f, 1.0f };
    thread float* p = &x;
    *p += 1.0f;
    add(p, 2.0f);
    add(&y, x);
    nested(&y);
    nested(&s.a);
    fill(&s, y);
    thread float* q = a + 1;
    add(q, 5.0f);
    add(&a[3], 6.0f);
    S t = { x, y };
    addAfter(t.a++, &t.a);
    addBefore(&t.b, t.b++);
    out[g] = x + y + s.a + s.b + walk(&a[0]) + q[0] + a[3] + t.a + t.b * 3.0f;
}
