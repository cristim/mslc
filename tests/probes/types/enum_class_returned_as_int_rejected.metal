// EXPECT: error does not accept a value of scoped enum E
// A scoped enumeration converts to no return type without a cast.
#include <metal_stdlib>
using namespace metal;
enum class E : uchar { a };
int f(E e) { return e; }
kernel void k(device int* o [[buffer(0)]]) { o[0] = f(E::a); }
