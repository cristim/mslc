// EXPECT: error another argument reads or writes the same storage
// &s.a is copied in and out, so a second way into s in the same call is refused.
struct S { float a; float b; };
void f(thread float* p, thread S* s) { *p = 1.0f; s->a = 2.0f; }
kernel void helper_pointer_member_aliased_rejected(device float* out [[buffer(0)]])
{
    S s = { 0, 0 };
    f(&s.a, &s);
    out[0] = s.a;
}
