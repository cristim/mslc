// EXPECT: error chooses the explicit constructor "S::S(float)"
// C++17 [over.match.list]: copy-list-initialisation may not use an explicit constructor.
struct S { float x; explicit S(float a) : x(a) {} S(float a, float b) : x(a + b) {} };
kernel void ctor_overload_explicit_copy_list_rejected(device float *out [[buffer(0)]], device const float *in [[buffer(1)]]) {
	S s = {in[0]}; out[0] = s.x;
}
