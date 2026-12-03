// EXPECT: valid
// DISASM: OpStore
// Refs #416: a typedef in a function body is the alias "using u_t = uint;", gone with its block.
#include <metal_stdlib>
using namespace metal;
kernel void typedef_inside_function_valid(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ typedef uint u_t; u_t v = i; out[i] = v; }
