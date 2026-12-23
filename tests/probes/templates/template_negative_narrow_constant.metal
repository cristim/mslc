// EXPECT: valid
// DISASM: %short_n5
// DISASM: %char_n128
// DISASM: %int_11
// DISASM-NOT: %int_99
// A negative template constant of type short or char has that type, not int.
#include <metal_stdlib>
using namespace metal;
int g(short x) { return 11; }
int g(int x) { return 99; }
template <short N> int f() { return g(N) + int(N); }
template <char N> int h() { return N; }
kernel void k(device int* o [[buffer(0)]]) {
	o[0] = f<-5>();
	o[1] = h<-128>();
}
