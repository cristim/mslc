// EXPECT: valid
// A guard: file-scope names matrix and packed_vec.
#include <metal_stdlib>
using namespace metal;
constant float matrix = 2;
enum { packed_vec = 4 };
kernel void k(device int* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
  o[i] = (matrix < float(i)) + (packed_vec<int(i)) + (matrix<3.0f ? packed_vec : 0);
}
