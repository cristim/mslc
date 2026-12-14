// EXPECT: error the typedef "T" cannot be referenced with a struct specifier
//
// Apple refuses it with the same words.
#include <metal_stdlib>
using namespace metal;
typedef struct { float a; } T;
using B = struct T;
kernel void using_alias_of_struct_keyword_typedef_tag_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
