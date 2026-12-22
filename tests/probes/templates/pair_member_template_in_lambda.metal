// EXPECT: valid
// A lambda calls a non-const member template of an object it captures by reference (#538, #548).
// DISASM-MATCH: OpIMul %int %[0-9]+ %int_100
#include <metal_stdlib>
using namespace metal;
struct C { int n; template <typename T> int add(T v) { n += int(v); return n; } };
kernel void k(device int* o [[buffer(0)]]) {
	C c = { 40 };
	auto f = [&] { return c.add(2u); };
	int r = f();
	o[0] = r + c.n * 100;
}
