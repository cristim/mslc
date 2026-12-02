// EXPECT: valid
// DIFFCHECK-RANGE: next 0 3
// A pointer local to a struct: reassigned under a condition, then read with
// ->, * and an index, each at the Metal size of the element.
#include <metal_stdlib>
using namespace metal;
struct Segment { float4 value; float w; };
kernel void pointer_local_struct(device Segment* segments [[buffer(0)]], device float* out [[buffer(1)]],
                                 constant uint* next [[buffer(2)]], uint gid [[thread_position_in_grid]])
{
    device Segment* segment = segments + gid;
    if (next[gid] % 2u != 0u) {
        segment = segments + 16 + next[gid];
    }
    out[gid] = segment->value.x + segment[1].value.y + (*segment).value.z;
    device Segment* s2 = segment;
    s2 = s2 - 1;
    s2++;
    s2->w = 2.0f * s2->value.w;
    out[gid + 16] = s2->w;
}
