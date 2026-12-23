// A template below the redeclaration that adds a default uses it, also after a template above it was read.
// EXPECT: valid
// DISASM-MATCH: OpTypeArray %int %uint_15(_[0-9]+)?[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int f(int a, int b) { return a * 10 + b; }
template<int N> int t0() { return N; }
constexpr int f(int a, int b = 5);
template<int N> int t1() { int arr[f(1)]; arr[0] = N; return arr[0] + sizeof(arr); }
kernel void k(device int* o [[buffer(0)]]) { o[0] = t0<1>(); o[1] = t1<2>(); }
