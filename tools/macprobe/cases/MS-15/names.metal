// MS-15 request: binding names of struct members
struct In { texture2d<float> tex [[texture(0)]]; sampler smp [[sampler(0)]]; }; struct All { In in; device float4* out [[buffer(0)]]; }; kernel void names(All all) { all.out[0] = all.in.tex.sample(all.in.smp, float2(0.5f), level(0)); }
