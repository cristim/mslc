// EXPECT: valid
// DISASM: OpCapability DemoteToHelperInvocation
// DISASM: OpExtension "SPV_EXT_demote_to_helper_invocation"
// DISASM: OpDemoteToHelperInvocation
// DISASM-NOT: OpKill
//
// discard_fragment() marks the fragment discarded and keeps executing it (MSL 6.11.1.3), so
// derivatives after it stay defined. Apple accepts it in a fragment function and rejects it in
// a vertex or kernel function ("not allowed within a vertex function").
#include <metal_stdlib>
using namespace metal;
struct In { float2 uv; };
fragment float4 discard_fragment_demotes(texture2d<float> t [[texture(0)]],
    sampler s [[sampler(0)]], In in [[stage_in]])
{
    if (in.uv.x > 0.5) {
        discard_fragment();
    }
    return t.sample(s, in.uv);
}
