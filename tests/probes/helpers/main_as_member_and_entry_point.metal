// EXPECT: valid
// Only a function of file scope that is no entry point is refused the name main.
#include <metal_stdlib>
using namespace metal;
namespace N { float main(float x) { return x; } }
struct S { float v; float main() const { return v; } };
kernel void main(device float *o [[buffer(0)]]) { S s = { 2 }; o[0] = s.main() + N::main(1); }
