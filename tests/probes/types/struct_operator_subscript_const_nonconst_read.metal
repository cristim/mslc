// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: const vs non-const operator[] read selection across locals, prvalues, conditionals, commas and chaining.
#include <metal_stdlib>
using namespace metal;

struct Inner {
    float v[4];
    float operator[](int i) const thread { return v[i] + 100.0f; }
    thread float& operator[](int i) thread { v[i] += 200.0f; return v[i]; }
};

struct Outer {
    float base;
    Inner operator[](int i) const thread { return Inner{{base + float(i), 2.0f, 3.0f, 4.0f}}; }
    const Inner operator[](uint i) const thread { return Inner{{base + float(i) + 10.0f, 5.0f, 6.0f, 7.0f}}; }
};

const Inner makeConst() { return Inner{{1.0f, 2.0f, 3.0f, 4.0f}}; }
Inner makeMut() { return Inner{{1.0f, 2.0f, 3.0f, 4.0f}}; }

kernel void struct_operator_subscript_const_nonconst_read(device float* out [[buffer(0)]], constant bool& cond [[buffer(1)]]) {
    Inner a = Inner{{1.0f, 2.0f, 3.0f, 4.0f}};
    const Inner cs = Inner{{1.0f, 2.0f, 3.0f, 4.0f}};
    Outer o = Outer{3.0f};
    out[0] = a[0] + cs[0] + Inner{{5.0f, 6.0f, 7.0f, 8.0f}}[0] + makeMut()[1] + makeConst()[1];
    out[1] = (0, cs)[1] + (cond ? cs : cs)[2] + (cond ? cs : Inner{{9.0f, 10.0f, 11.0f, 12.0f}})[0];
    out[2] = o[0][1] + o[1u][1] + a.v[0];
}
