// EXPECT: valid
// MSL 5.8.1.2, issue #528: the entry of a gated argument names its gate and the constants behind the gates are
// listed, though nothing reads them.
// REFLECT: "param_index": 0, "function_constant": "g", "name": "p"
// REFLECT: "param_index": 1, "function_constant": "h", "name": "q"
// REFLECT: "param_index": 2, "name": "o"
// REFLECT: "param_index": 3, "function_constant": "g", "name": "t"
// REFLECT: "param_index": 4, "function_constant": "g", "name": "tb"
// REFLECT: "param_index": 5, "function_constant": "h", "name": "s"
// REFLECT: "param_index": 6, "function_constant": "h", "name": "args"
// REFLECT: { "name": "g", "type": "bool", "index": 0, "spec_id": 65536
// REFLECT: { "name": "h", "type": "bool", "index": 1, "spec_id": 65537
// REFLECT: { "name": "c", "type": "int", "index": 2, "spec_id": 65538
#include <metal_stdlib>
using namespace metal;
constant bool g [[function_constant(0)]];
constant bool h [[function_constant(1)]];
constant int c [[function_constant(2)]];
struct Args { device int *a; texture2d<float> m; };
kernel void k(device int *p [[buffer(c), function_constant(g)]], device int *q [[buffer(c), function_constant(h)]],
              device int *o [[buffer(0)]], texture2d<float> t [[texture(0), function_constant(g)]],
              texture_buffer<float> tb [[texture(1), function_constant(g)]],
              sampler s [[sampler(0), function_constant(h)]],
              constant Args &args [[buffer(1), function_constant(h)]]) { o[0] = 1; }
