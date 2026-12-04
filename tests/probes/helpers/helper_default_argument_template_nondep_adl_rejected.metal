// EXPECT: error no matching function for call to "u"
// A non-dependent ADL call inside a template binds at the template definition and misses later defaults.
#include <metal_stdlib>
using namespace metal;
namespace N {
struct S { float v; };
float u(S a, float b);
}
template <typename T>
float caller_nondep(T x) { return u(N::S{1.5f}) + float(x) * 0.0f; }
namespace N {
float u(S a, float b = 2.0f) { return a.v + b; }
}
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	r[g] = caller_nondep(float(g));
}
