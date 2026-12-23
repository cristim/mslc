// EXPECT: valid
// MSL 5.2.3.6: each kernel lists the NumWorkgroups variable it reads in its own interface.
// DISASM-ENTRY-BUILTINS: a NumWorkgroups
// DISASM-ENTRY-BUILTINS: b NumWorkgroups
kernel void a(device uint* o [[buffer(0)]],
              uint n [[threads_per_grid]])
{
    o[0] = n;
}
kernel void b(device uint* o [[buffer(0)]],
              uint n [[threads_per_grid]])
{
    o[0] = n;
}
