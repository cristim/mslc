// EXPECT: valid
// DISASM-MATCH: OpConstant %uint 7
// DISASM-MATCH: OpFunctionCall %uint
//
// A lambda reads a constant parameter of the enclosing template without capturing it, one body per instance
// ([temp.inst]). clang++: add<1>(2) is 21 and add<7>(3) is 37.
#include <metal_stdlib>
using namespace metal;
template <int N> uint add(uint x) { auto f = [=](uint y) { return x * y + N; }; return f(10); }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = add<1>(2); o[1] = add<7>(3); }
