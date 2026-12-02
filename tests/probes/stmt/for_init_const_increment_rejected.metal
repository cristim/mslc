// EXPECT: error cannot store through "i"
// Negative control: the variable of `for (const int i = 0; ...)` is const, so ++i is rejected, as Apple's
// "cannot assign to variable 'i' with const-qualified type 'const int'".
kernel void for_init_const_increment_rejected(device float* out [[buffer(0)]]) {
    for (const int i = 0; i < 2; ++i) { out[0] = 1; }
}
