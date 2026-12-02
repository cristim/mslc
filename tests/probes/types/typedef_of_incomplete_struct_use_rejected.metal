// EXPECT: error which is not a struct this source has declared in full
//
// A name that only has a forward declaration behind it is not a complete type; Apple rejects a value of it.
#include <metal_stdlib>
using namespace metal;
typedef struct Missing Alias;
struct Holder { Alias a; };
kernel void typedef_of_incomplete_struct_use_rejected(device Holder* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i].a.x = 1.0f; }
