// EXPECT: valid
// DISASM-MATCH: OpIAdd %int
// DISASM-MATCH: OpISub %int
// Refs #461: a postfix step yields the value read before the store, a prefix step the one stored; the member
// function's items[size++] = v stores at the old size.
#include <metal_stdlib>
using namespace metal;
struct Stack { int size; float items[4]; void push(float v) { items[size++] = v; } };
kernel void k(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ int x = int(i); Stack s; s.size = 0; s.push(1.0f); out[i] = x++ + --x + s.size; }
