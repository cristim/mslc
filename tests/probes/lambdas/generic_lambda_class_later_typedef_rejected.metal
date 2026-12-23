// EXPECT: error is declared after the class template that uses it
#include <metal_stdlib>
using namespace metal;
typedef uint U;
namespace m {
template <typename T> struct B { T v; uint f() const { auto g = [](auto y) { return uint(U(y)); }; return g(v); } };
typedef ushort U;
}
kernel void k(device uint *o [[buffer(0)]]) { m::B<uint> b = { 65539u }; o[0] = b.f(); }
