// EXPECT: valid
// DISASM: %int_11
// DISASM: %int_33
// size<E> and size<uint> are two instances: the first calls w(E) (11), the second w(uint) (33).
#include <metal_stdlib>
using namespace metal;
enum class E : uint { A = 1 };
int w(E x) { return 11; }
int w(uint x) { return 33; }
template <typename T> int size(T x) { return w(x); }
kernel void k(device int* o [[buffer(0)]]) {
	E e = E(o[0]);
	o[0] = size(e);
	o[1] = size(uint(o[1]));
}
