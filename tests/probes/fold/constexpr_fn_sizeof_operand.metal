// A call under sizeof is not evaluated: lengths, constants, labels and enumerators are as without the evaluator.
// EXPECT: valid
// DISASM-MATCH: OpTypeArray %int %uint_4(_[0-9]+)?[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int sq(int x) { return x * x; }
constant uint s = sizeof(int4(sq(1)));
kernel void k(device int* o [[buffer(0)]]) {
	int a[sizeof(int(sq(1)))];
	a[0] = 1;
	switch (o[1]) { case sizeof(int4(sq(1))): o[2] = 1; }
	o[0] = a[0] + s;
}
