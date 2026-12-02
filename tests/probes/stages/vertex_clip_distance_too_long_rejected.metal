// EXPECT: error [[clip_distance]], which mslc lowers as a float array of at most 8 elements
//
// Apple's front end accepts 9; Vulkan guarantees 8, and mslc rejects the rest as unsupported.
#include <metal_stdlib>
using namespace metal;
struct VOut {
    float4 position [[position]];
    float clip_distance [[clip_distance]][9];
};
vertex VOut vertex_clip_distance_too_long_rejected(uint vid [[vertex_id]])
{
    VOut out;
    out.position = float4(float(vid), 0.0, 0.0, 1.0);
    return out;
}
