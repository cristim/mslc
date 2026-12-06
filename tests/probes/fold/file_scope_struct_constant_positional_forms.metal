// EXPECT: valid
//
// The ordered forms beside the "=" list: S{...}, a nested In{...}, and an array of S.
struct In { float x; int y; };
struct S { float a; int b; In n; float2 v; };

constant S g1 = S{1.0f, 2, In{3.0f, 4}, {5.0f, 6.0f}};
constant S g2[2] = { {1.0f, 2, {3.0f, 4}, float2(1.0f)}, {7.0f, 8, {9.0f, 1}, float2(2.0f)} };

kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]]) {
    out[0] = g1.v.y + g2[i & 1].n.x + float(g2[i & 1].b);
}
