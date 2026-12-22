// MS-28: does a file-scope constant pixel take a braced half4, and its value //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
constant rgba8unorm<half4> kColour = {half4(0.5h)};
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    p[0] = kColour; o[1] = float4(half4(kColour));
}
