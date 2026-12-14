// EXPECT: valid
//
// The counterpart of the template_pointer_no_address_space probes: a pointer with an address space before or after
// the type, and every "*" that is a product or a dereference, in templates that are and are not instantiated.
// Apple accepts all of it.
#include <metal_stdlib>
using namespace metal;
struct S { float uchar; };
template <typename T> struct W { device T *p; T thread *q; const device T *r; const T device *s; };
template <typename T> using P = device T *;
template <typename T> float unused(device T *p, constant T *c, T const thread *t) { return 1.0f; }
template <typename T> T product(T a, T b, S s) { T c = a * b; return c * T(2) * (T)s.uchar * float(a) * 1.0f; }
template <typename T> T through(device T *p) { T a = *p; return a * *p; }
template <typename T, int N> struct A { char c[sizeof(T) * N]; float f[sizeof(float) * 2]; int twice() const { return N * 2; } };
kernel void template_pointer_address_space_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    S s;
    s.uchar = 1.0f;
    A<float, 2> a;
    out[i] = product(2.0f, 3.0f, s) + through(out) + float(a.twice() + sizeof(a.c));
}
