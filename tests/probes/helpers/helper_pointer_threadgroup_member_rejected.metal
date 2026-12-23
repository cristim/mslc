// EXPECT: error a threadgroup member and pointers into a buffer are not lowered yet
struct S { float a; };
void f(threadgroup float* p) { *p = 1.0f; }
kernel void helper_pointer_threadgroup_member_rejected(device float* out [[buffer(0)]])
{
    threadgroup S s;
    f(&s.a);
    out[0] = s.a;
}
