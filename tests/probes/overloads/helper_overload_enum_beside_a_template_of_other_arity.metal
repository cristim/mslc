// EXPECT: valid
// DISASM: %int_11
// DISASM: %int_5
// DISASM-NOT: %int_99
// A template of another arity beside f(E, int) does not stand in the way of the call's type.
#include <metal_stdlib>
using namespace metal;
enum E { ea = 3, eb };
template <typename T> T f(T x) { return x; }
int f(E e, int y) { return 11; }
int g(int x) { return 5; }
int g(float x) { return 99; }
kernel void k(device int* o [[buffer(0)]]) {
	int r = f(eb, 1);
	o[0] = r + f(o[1]);
	o[2] = g(f(eb, 1));
}
