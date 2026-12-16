// EXPECT: valid
//
// The counterpart of the forward_struct_after probes: "struct F;" after a function or an enumerator of that name,
// after a typedef named for the struct it names, and after the struct's own definition. Apple accepts each.
float Fn(float x) { return x + 1.0f; }
struct Fn;
enum E { Shared };
struct Shared;
typedef struct Later Later;
struct Later;
struct Later { float a; };
typedef struct Done { float a; float b; } Done;
struct Done;
static_assert(sizeof(Later) == 4 && sizeof(Done) == 8, "the typedefs name their structs");
kernel void forward_struct_after_same_name_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    Later l;
    l.a = Fn(1.0f);
    out[i] = l.a + float(Shared);
}
