// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: const thread vs const constant operator[] overloads select by receiver address space.
#include <metal_stdlib>
using namespace metal;

struct S {
    float4 data[2];
    float4 operator[](uint i) const thread { return data[i] + float4(10.0f); }
    float4 operator[](uint i) const constant { return data[i] + float4(20.0f); }
};

struct G {
    float4 v;
    float4 operator[](uint i) const thread { return v + float4(float(i)); }
    float4 operator[](uint i) const constant { return v + float4(float(i) + 100.0f); }
};

constant G g_cb = { .v = float4(1.0f, 2.0f, 3.0f, 4.0f) };

kernel void struct_operator_subscript_address_space_overloads(device float4* out [[buffer(0)]], constant S& cb [[buffer(1)]]) {
    S local = S{{float4(1.0f), float4(2.0f)}};
    out[0] = local[0u] + cb[1u] + g_cb[0u];
}
