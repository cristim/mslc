// EXPECT: valid
// DISASM-MATCH: OpEntryPoint GLCompute %[^ ]+ "a"
// DISASM-MATCH: OpEntryPoint GLCompute %[^ ]+ "b"
//
// One helper's generic lambda and one template's lambda, used by two entry points. clang++: h(1u) is 8.
#include <metal_stdlib>
using namespace metal;
template <typename T> T t(T x) { T n = x; auto f = [&](T y) { n += y; return n; }; return f(x); }
uint h(uint x) { uint n = x; auto g = [&](auto y) { n += y; return n; }; return g(1u) + g(ushort(2)) + t(x); }
kernel void a(device uint *o [[buffer(0)]]) { o[0] = h(1u); }
kernel void b(device uint *o [[buffer(0)]]) { o[0] = h(2u); }
