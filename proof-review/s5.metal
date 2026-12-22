// EXPECT: valid (master accepts): unused overloads whose structs flatten alike
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
struct T { device float* q; };
float get(S s) { return s.p[0]; }
float get(T s) { return s.q[1]; }
kernel void k(device float* o [[buffer(0)]]) { o[0] = 1; }
