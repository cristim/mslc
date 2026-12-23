// EXPECT: valid
// Refs #579: a template parameter default that names a struct, beside a specialization with nothing calling either.
#include <metal_stdlib>
using namespace metal;
struct S { uint v; };
template <typename T, typename U = S> uint f(T a);
template <> uint f<float>(float a) { return 9u; }
template <typename T, typename U> uint f(T a) { return 1u; }
kernel void template_redecl_default_specialization_only_valid(device uint *o [[buffer(0)]]) {
	o[0] = 5u;
}
