// MS-11 request: empty user_annotation
[[user_annotation("")]] kernel void a(device uint *o [[buffer(0)]]) { o[0] = 1; }
