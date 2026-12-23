// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float %[0-9]+ %[0-9]+
// DISASM-MATCH: OpIEqual %bool
// DISASM-MATCH: OpINotEqual %bool
// DISASM-MATCH: OpVariable %_ptr_Function__ptr_PhysicalStorageBuffer__struct_[0-9]+ Function
// A pointer member read into a pointer local, passed to a helper, stepped and compared; a list is walked.
struct Node { float v; device Node *next; };
struct S { device Node *head; device Node *end; device float *p; };
float value(device Node *n) { return n->next->v; }
kernel void struct_pointer_member_values(constant S &s [[buffer(0)]], device float *o [[buffer(1)]])
{
    float sum = 0;
    for (device Node *n = s.head; n != s.end; n = n->next) {
        sum += n->v;
    }
    auto q = s.p;
    device float *r = s.p + 1;
    o[0] = sum + value(s.head) + value(s.head->next) + q[0] + r[0] + (s.p + 1)[0];
    o[1] = s.head->next == s.end ? 1.0 : 0.0;
}
