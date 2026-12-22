// MS-01 request: seq_cst fetch_add //! grid 32; buffer 0 uint 32
kernel void k(device atomic_uint*o [[buffer(0)]]) { atomic_fetch_add_explicit(o,1u,memory_order_seq_cst); }
