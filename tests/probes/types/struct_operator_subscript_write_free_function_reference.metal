// A store goes through the thread reference a free function returns.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
thread float& ref(thread float& x) { return x; }
kernel void struct_operator_subscript_write_free_function_reference_rejected(device float* out [[buffer(0)]]) { float x = 1; ref(x) = 9.0f; out[0] = x; }
