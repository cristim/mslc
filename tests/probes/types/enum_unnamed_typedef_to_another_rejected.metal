// EXPECT: error does not convert to it
// Refs #560. Two typedef'd unnamed enums are two types; clang++ refuses the initialisation.
#include <metal_stdlib>
using namespace metal;
typedef enum { a = 1 } A;
typedef enum { b = 2 } B;
kernel void k(device uint *o [[buffer(0)]]) { A x = b; o[0] = uint(x); }
