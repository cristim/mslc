// EXPECT: valid
#include <metal_stdlib>
using namespace metal;

struct SingleVoid {
    float v[4];
    void operator[](int i) { v[i] += 1.0f; }
};

struct MultiVoid {
    float v[4];
    void operator[](int i) { v[i] += 1.0f; }
    void operator[](uint i) { v[i] += 2.0f; }
    void operator[](int i) const { (void)v[i]; }
};

kernel void struct_operator_subscript_conditional_void(device float* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    SingleVoid sv0 = SingleVoid{{1.0f, 2.0f, 3.0f, 4.0f}};
    SingleVoid sv1 = SingleVoid{{5.0f, 6.0f, 7.0f, 8.0f}};
    ((g & 1u) != 0u ? sv0 : sv1)[0];

    MultiVoid mv0 = MultiVoid{{1.0f, 2.0f, 3.0f, 4.0f}};
    MultiVoid mv1 = MultiVoid{{5.0f, 6.0f, 7.0f, 8.0f}};
    ((g & 1u) != 0u ? mv0 : mv1)[0];
    ((g & 1u) != 0u ? mv0 : mv1)[1u];
    ((g & 1u) != 0u ? ((g & 2u) != 0u ? mv0 : mv1) : mv0)[0];

    const MultiVoid cv0 = MultiVoid{{1.0f, 2.0f, 3.0f, 4.0f}};
    const MultiVoid cv1 = MultiVoid{{5.0f, 6.0f, 7.0f, 8.0f}};
    ((g & 1u) != 0u ? cv0 : cv1)[0];

    out[g] = sv0.v[0] + sv1.v[0] + mv0.v[0] + mv1.v[1] + cv0.v[0] + cv1.v[0];
}
