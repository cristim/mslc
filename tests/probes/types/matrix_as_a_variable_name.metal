// EXPECT: valid
// A guard: a local, parameter, member, global or enumerator called matrix (or packed_vec) is not the
// library's matrix<T, C, R>, and "<" after it compares.
#include <metal_stdlib>
using namespace metal;
struct U { float4x4 matrix; float packed_vec; };
struct M {
  float x;
  float matrix;
  float below(float x) const { return matrix < x ? 1.0f : matrix<x ? 2.0f : 3.0f; }
};
namespace g { constant int matrix = 2; constant int packed_vec = 3; }
static int cmp(int matrix, int packed_vec) { return matrix < packed_vec ? matrix : packed_vec; }
kernel void k(constant U& u [[buffer(0)]], device float4* o [[buffer(1)]], device int* n [[buffer(2)]]) {
  float4x4 matrix = u.matrix;
  float4 x = float4(1);
  o[0] = matrix * x;
  { float matrix = x.x; o[1] = matrix < x.y ? x : o[0]; }
  n[0] = cmp(1, 2) + g::matrix<3;
  n[1] = g::packed_vec < 4 ? 1 : 0;
  for (int packed_vec = 0; packed_vec<3; ++packed_vec) { n[2] += packed_vec; }
  { using namespace g; n[3] = g::matrix < 5 ? packed_vec : 0; }
  M m = { 1, 2 };
  o[2] = float4(m.below(3), m.matrix < u.packed_vec, 0, 0);
  if (u.matrix[0].x < 1.0f) { float matrix = 2; matrix < 3 ? n[4] = 1 : n[4] = 2; }
}
