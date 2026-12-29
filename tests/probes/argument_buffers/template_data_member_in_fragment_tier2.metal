// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// A data member of a template argument buffer in a fragment function, whose set is 1.
// REFLECT: "kind": "Buffer", "metal_index": 0, "descriptor": { "set": 1, "binding": 0 }, "member": 0, "param_index": 0, "name": "r"
// REFLECT: "kind": "Buffer", "metal_index": 1, "descriptor": { "set": 1, "binding": 0 }, "member": 1, "param_index": 1, "name": "x"
// REFLECT: "address_space": "constant", "encoded_length": 32, "alignment": 16, "requires": [ "buffer_memory", "resource_heap" ]
// REFLECT: { "name": "k", "kind": "Data", "id": 1, "array_length": 1, "offset": 16, "size": 16, "type": "float4" }
#include <metal_stdlib>
using namespace metal;
template <typename T> struct R { texture2d<T> t; vec<T, 4> k; };
fragment float4 f(constant R<float>& r, constant float& x) { return r.t.read(uint2(0)) + r.k * x; }
