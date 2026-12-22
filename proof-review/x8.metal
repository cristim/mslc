// EXPECT valid : a non-static helper with a bool pointer; with --compile-library it also compiles, and no linkage export of lib appears
#include <metal_stdlib>
using namespace metal;
bool lib(const device bool* p, uint i) { return p[i]; }
kernel void x8(const device bool* a [[buffer(0)]], device uint* o [[buffer(1)]], uint i [[thread_position_in_grid]]) { o[i] = uint(lib(a, i)); }
