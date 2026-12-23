// A template above the redeclaration does not see the default it adds, whichever template is read first.
// EXPECT: error no function "f" declared before this takes these arguments
#include <metal_stdlib>
using namespace metal;

constexpr int f(int a, int b) { return a * 10 + b; }
template<int N> int t0() { int arr[f(1)]; arr[0] = N; return arr[0]; }
constexpr int f(int a, int b = 5);
template<int N> int t1() { int arr[f(1)]; arr[0] = N; return arr[0]; }
kernel void k(device int* o [[buffer(0)]]) { o[1] = t1<2>(); o[0] = t0<1>(); }
