// EXPECT: error "next" is a pointer, so ".value" has to be written "->value"
// A pointer member's pointee is reached with ->, as Apple requires.
struct Node { float value; device Node *next; };
kernel void struct_pointer_member_dot_rejected(device Node *n [[buffer(0)]], device float *o [[buffer(1)]])
{ o[0] = n->next.value; }
