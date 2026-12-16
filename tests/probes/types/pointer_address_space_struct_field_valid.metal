// EXPECT: valid
//
// The counterpart of pointer_no_address_space_struct_field_rejected: with the address space, before or after the
// struct keyword, Apple and mslc take the field.
#include <metal_stdlib>
using namespace metal;
struct F { float a; };
struct G { device struct F *p; struct F constant *q; float a; };
kernel void pointer_address_space_struct_field_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = float(sizeof(device struct F *));
}
