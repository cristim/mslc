// EXPECT: error only applies to kernel functions
[[max_total_threads_per_threadgroup(64)]] vertex float4 v() { return float4(0); }
