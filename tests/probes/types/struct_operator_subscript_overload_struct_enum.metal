// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: overloaded operator[] returning different structs (structOf) or matching enums (enumOf).
#include <metal_stdlib>
using namespace metal;

enum class E : int { A = 1, B = 2 };
struct InnerA { float a; };
struct InnerB { float b; };

struct S {
    float v;
    InnerA operator[](int i) const { return InnerA{v + float(i)}; }
    InnerB operator[](uint i) const { return InnerB{v + float(i) * 2.0f}; }
};

struct ES {
    E e;
    E operator[](int i) const { return i == 0 ? e : E::B; }
    E operator[](uint i) const { return i == 0u ? e : E::A; }
};

struct ES2 {
    E e;
    E operator[](int i) const { return i == 0 ? e : E::B; }
    int operator[](uint i) const { return int(i); }
};

kernel void struct_operator_subscript_overload_struct_enum(device float* out [[buffer(0)]]) {
    S s = S{3.0f};
    ES es = ES{E::A};
    ES2 es2 = ES2{E::A};
    E x = es2[0];
    int y = es2[1u];
    out[0] = s[0].a + s[1u].b + (es[0] == E::A ? 1.0f : 0.0f) + (es[1u] == E::A ? 2.0f : 0.0f)
        + (x == E::A ? float(y) : 0.0f);
}
