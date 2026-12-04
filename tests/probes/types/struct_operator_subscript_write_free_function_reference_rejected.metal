// EXPECT: error expression is not assignable
// Refs #470: a free function returning thread float&; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
thread float& ref(thread float& x) { return x; }
kernel void struct_operator_subscript_write_free_function_reference_rejected(device float* out [[buffer(0)]]) { float x = 1; ref(x) = 9.0f; out[0] = x; }
