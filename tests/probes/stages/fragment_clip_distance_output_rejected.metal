// EXPECT: error [[clip_distance]], which is only valid on a vertex output
#include <metal_stdlib>
using namespace metal;
struct FOut {
    float4 color [[color(0)]];
    float clip_distance [[clip_distance]][4];
};
fragment FOut fragment_clip_distance_output_rejected()
{
    FOut out;
    out.color = float4(1.0);
    return out;
}
