// EXPECT: valid
// A device argument buffer and a writable pointer member.
// REFLECT: "address_space": "device"
// REFLECT: "kind": "Pointer", "id": 1, "array_length": 1, "offset": 8, "size": 8, "descriptor": { "set": 0, "binding": 0 }, "descriptor_type": "Address", "member": 0, "access": "ReadWrite"
// REFLECT: "descriptor_type": "StorageImage", "texture_access": "Write"
#include <metal_stdlib>
using namespace metal;
struct R {
    texture2d<float, access::write> out [[id(0)]];
    device float* data [[id(1)]];
};
kernel void k(device R& r [[buffer(3)]], uint i [[thread_position_in_grid]]) {
    r.data[i] = 1.0;
    r.out.write(float4(r.data[i]), uint2(i, 0));
}
