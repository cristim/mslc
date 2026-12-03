// EXPECT: valid
// DISASM: OpFunctionCall %float
// DISASM: %float_2
// DISASM-MATCH: OpFunctionCall %int .* %int_1
// Refs #460: a call that leaves out trailing arguments takes the defaults, a later declaration of a prototype
// inherits the prototype's, and the overloads that default differently each take their own.
#include <metal_stdlib>
using namespace metal;
float f(float a, float b = 2.0f) { return a * b; }
int g(int a, int b = 1, int c = 2);
int g(int a, int b, int c) { return a + b + c; }
int g(float a, int b = 5) { return int(a) + b; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = f(1.0f) + f(1.0f, 3.0f) + float(g(1)) + float(g(1.0f)); }
