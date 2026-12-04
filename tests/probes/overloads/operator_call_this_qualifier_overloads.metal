// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: operator() ranks non-const thread, const thread and const constant receivers.
#include <metal_stdlib>
using namespace metal;

struct F {
    float bias;
    float operator()(int x) const thread { return bias + float(x) + 10.0f; }
    float operator()(int x) thread { bias += 5.0f; return bias + float(x) + 20.0f; }
    float operator()(int x) const constant { return bias + float(x) + 30.0f; }
};

struct G {
    float k;
    float operator()(int x) const thread { return k + float(x); }
    float operator()(int x) const constant { return k + float(x) + 100.0f; }
};

const F makeConstF() { return F{2.0f}; }

kernel void operator_call_this_qualifier_overloads(device float* out [[buffer(0)]], constant F& cf [[buffer(1)]], constant G& cg [[buffer(2)]]) {
    F f = F{1.0f};
    const F k = F{1.0f};
    G g = G{3.0f};
    out[0] = f(4) + k(4) + cf(4) + F{2.0f}(4) + makeConstF()(4) + f.bias;
    out[1] = g(2) + cg(2);
}
