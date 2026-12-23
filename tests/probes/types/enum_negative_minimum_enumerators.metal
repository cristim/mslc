// EXPECT: valid
// DISASM: %char_n128
// DISASM: %short_n32768
// DISASM: %int_n128
// DISASM: %int_n127
// The minimum of a char or short enum stays negative, at run time and in a file-scope constant.
#include <metal_stdlib>
using namespace metal;
enum C : char { n = -128 };
enum S : short { m = -32768 };
constant int K = n;
constant int L = n + 1;
kernel void k(device int* o [[buffer(0)]], device C* c [[buffer(1)]]) {
	o[0] = n;
	o[1] = m;
	o[2] = c[0] == n ? 1 : 0;
	o[3] = K;
	o[4] = L;
}
