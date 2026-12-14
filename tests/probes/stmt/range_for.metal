// EXPECT: valid
// DISASM: OpLoopMerge
// "for (T a : range)" over an array: a local, a file-scope constant and a member, by value, const and auto, with
// continue and break, and nested. Apple accepts each; the values are compared with Apple's by execution in
// tests/diffcheck/kernel/condition_declarations.metal.
struct S { float v[3]; };
constant float g[3] = { 1, 2, 3 };
kernel void range_for(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float arr[4] = { 1, 2, 3, 4 };
    S s = { { 1, 2, 3 } };
    for (float a : arr) { if (a == 2) continue; if (a == 4) break; out[i] += a; }
    for (auto a : arr) out[i] += a;
    for (int a : arr) { out[i] += a; }
    for (const float a : g) { for (float b : s.v) { out[i] += a * b; } }
    for (float a : arr) { { float a = 1; out[i] += a; } }
}
