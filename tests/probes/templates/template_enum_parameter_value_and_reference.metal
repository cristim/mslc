// EXPECT: valid
// DISASM: %int_11
// DISASM: %int_12
// DISASM: %int_13
// A parameter of the same enumeration is an exact match in a template, by value, by const thread
// reference and by mutable reference ([over.ics.rank]), whatever the underlying type.
#include <metal_stdlib>
using namespace metal;
enum class E : uint { A = 1 };
template <typename T> T byValue(T x, E e) { return x + T(11); }
template <typename T> T byConstReference(T x, const thread E& e) { return x + T(12); }
template <typename T> T byReference(T x, thread E& e) { return x + T(13); }
kernel void k(device int* out [[buffer(0)]]) {
	E e = E::A;
	out[0] = byValue(out[0], E::A) + byConstReference(out[0], e) + byReference(out[0], e);
}
