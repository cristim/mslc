// EXPECT: error redefinition of "a" in the same scope
//
// Apple: "redefinition of 'a'". The loop variable is in the scope of the outermost block of the body.
kernel void range_for_redefined_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float arr[3] = { 1, 2, 3 };
    for (float a : arr) { float a = 1; out[i] += a; }
}
