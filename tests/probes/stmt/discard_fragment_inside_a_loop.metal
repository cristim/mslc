// EXPECT: valid
// DISASM-MATCH: OpDemoteToHelperInvocation[^B]*OpIAdd %int %[0-9]+ %int_7
// DISASM-MATCH: OpLoopMerge
//
// discard_fragment() does not end its block: the statement after it is emitted in the same block
// (no branch in between), and the loop goes on.
// Apple accepts a discard inside a for loop.
#include <metal_stdlib>
using namespace metal;
struct In { float2 uv; };
fragment float4 discard_fragment_inside_a_loop(texture2d<float> t [[texture(0)]],
    sampler s [[sampler(0)]], In in [[stage_in]])
{
    int seen = 0;
    for (int i = 0; i < 4; ++i) {
        if (in.uv.x > float(i)) {
            discard_fragment();
            seen += 7;
        }
    }
    return t.sample(s, in.uv) + float(seen);
}
