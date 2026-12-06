// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
// Each atomic is 4 bytes, as in Apple's compiler.
static_assert(sizeof(atomic<int>) == 4, "int");
static_assert(sizeof(atomic<uint>) == 4, "uint");
static_assert(sizeof(atomic<float>) == 4, "float");
static_assert(sizeof(metal::atomic<int32_t>) == 4, "int32_t");
kernel void k(device uint *o [[buffer(0)]]) {
  o[0] = sizeof(atomic<int>) + sizeof(atomic<uint>) + sizeof(atomic<float>);
}
