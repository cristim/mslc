// EXPECT: error builtin "sample_mask" is not available in a kernel function
// Negative control: Apple reports "invalid 'sample_mask' attribute for input declaration in a kernel function".
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint m [[sample_mask]]) { o[0] = m; }
