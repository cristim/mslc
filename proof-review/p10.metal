// EXPECT error (or valid with o[0] = 1, never 2): &c of a constant reference is a constant pointer, not a thread one
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; float bump() { a += 10; return 1; } };
float g(constant S* p){ return 1; } float g(const thread S* p){ return 2; }
float f(constant S& c){ return g(&c); }
kernel void k(device float* o [[buffer(0)]], constant S& c [[buffer(1)]]){ o[0]=f(c); }
