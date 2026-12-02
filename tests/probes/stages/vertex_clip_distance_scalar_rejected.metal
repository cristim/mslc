// EXPECT: error [[clip_distance]], which mslc lowers as a float array
//
// Apple's front end takes a scalar here; mslc lowers ClipDistance as a float array only, and rejects the rest
// as unsupported rather than miscompiling it.
#include <metal_stdlib>
using namespace metal;
struct VOut {
    float4 position [[position]];
    float clip_distance [[clip_distance]];
};
vertex VOut vertex_clip_distance_scalar_rejected(uint vid [[vertex_id]])
{
    VOut out;
    out.position = float4(float(vid), 0.0, 0.0, 1.0);
    out.clip_distance = 1.0;
    return out;
}
