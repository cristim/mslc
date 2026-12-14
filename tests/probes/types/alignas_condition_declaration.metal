// EXPECT: valid
// alignas and __attribute__((aligned)) on the variable a condition declares, on the one in an init-statement and on
// the variable of a range-based for. Apple gives each alignof 16.
kernel void alignas_condition_declaration(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float arr[3] = { 1, 2, 3 };
    int n = 2;
    if (alignas(16) float x = out[i]) { static_assert(alignof(x) == 16, "if"); out[i] = x; }
    if (float x __attribute__((aligned(16))) = out[i]) { static_assert(alignof(x) == 16, "if, aligned"); out[i] = x; }
    if (alignas(16) int x = 3; x > 2) { static_assert(alignof(x) == 16, "init-statement"); out[i] += x; }
    while (alignas(16) int x = n) { static_assert(alignof(x) == 16, "while"); out[i] += x; n--; }
    switch (alignas(16) int x = n) { case 1: static_assert(alignof(x) == 16, "switch"); out[i] = x; break; default: break; }
    for (alignas(16) float a : arr) { static_assert(alignof(a) == 16, "range-based for"); out[i] += a; }
    for (float a __attribute__((aligned(16))) : arr) { static_assert(alignof(a) == 16, "range-based for, aligned"); out[i] += a; }
}
