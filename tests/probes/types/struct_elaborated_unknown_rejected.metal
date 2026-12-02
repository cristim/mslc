// EXPECT: error elaborated struct type
//
// "struct Nope" with no earlier declaration is an error in Apple's compiler too (a field of an incomplete type).
#include <metal_stdlib>
using namespace metal;
struct Holder { struct Nope n; };
kernel void struct_elaborated_unknown_rejected(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = i; }
