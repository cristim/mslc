// EXPECT: valid
// A helper returning a thread reference keeps its reference status at call sites that supply default arguments.
#include <metal_stdlib>
using namespace metal;
struct S { int v; };
thread S& self(thread S& s, int d = 0) { return s; }
thread S& forward(thread S& s) { return self(s); }
kernel void k(device int* r [[buffer(0)]]) {
	S s{42};
	r[0] = forward(s).v;
}
