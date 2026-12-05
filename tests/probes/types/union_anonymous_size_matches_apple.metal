// EXPECT: valid
// The union is as big as its largest alternative, aligned as its most aligned one, and a struct
// after it starts past it; the asserts are checked by Apple as well.
#include <metal_stdlib>
using namespace metal;

struct Wide {
    uchar a;
    union {
        half h;
        float3 v;
    };
    uchar b;
};
static_assert(sizeof(Wide) == 48, "union is as big as its largest alternative");

kernel void union_anonymous_size_matches_apple(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]]) {
    out[i] = float(sizeof(Wide));
}
