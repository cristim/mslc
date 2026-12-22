// EXPECT: valid; the demoted block branches to the continue target; break and continue after a discard still work
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; float2 uv; };
fragment float4 fs(I i [[stage_in]]) { float s = 0; for (int n = 0; n < 4; ++n) { if (i.p.x > n) { discard_fragment(); continue; } if (i.p.y > n) { discard_fragment(); break; } s += n; } int m = 3; do { discard_fragment(); --m; } while (m > 0); return float4(s); }
