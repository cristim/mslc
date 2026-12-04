// EXPECT: error is called on an object in device, constant or threadgroup memory
// Apple refuses assigning a device element when S only declares a thread-qualified copy operator=.
struct S {
  float x;
  thread S& operator=(const thread S& o) thread { x = o.x + 1.0f; return *this; }
};
kernel void operator_copy_assignment_device_receiver_rejected(device S* buf [[buffer(0)]]) {
  S b{2.0f};
  buf[0] = b;
}
