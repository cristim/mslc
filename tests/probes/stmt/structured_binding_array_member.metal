// EXPECT: valid
// DISASM: _ptr_Function__arr_uint_uint_3
// The name bound to a C array member is that array, by value too: indexed, walked by a range-based for, measured
// and taken apart again, as the member itself would be ([dcl.struct.bind]).
#include <metal_stdlib>
using namespace metal;
struct S { uint arr[3]; uint n; };
kernel void structured_binding_array_member(device S *s [[buffer(0)]], device uint *o [[buffer(1)]])
{
    auto [r, n] = s[0];
    r[2] += 7u;
    uint total = uint(sizeof(r)) + n;
    for (uint x : r) total += x;
    auto [x, y, z] = r;
    o[0] = total + x + y + z + r[1];
}
