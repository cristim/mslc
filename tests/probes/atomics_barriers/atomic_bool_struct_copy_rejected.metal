// EXPECT: error holds an atomic and cannot be copied
// Apple deletes the copy constructor of a struct with an atomic member.
#include <metal_stdlib>
using namespace metal;
struct S { atomic_bool b; };
kernel void atomic_bool_struct_copy_rejected(device S* s [[buffer(0)]]) { S t = s[0]; }
