# Argument buffers

Status: implemented in three stages (issue #450 flattening, issue #451 resource arrays, issue #525
members read from memory). The reflection described here is additive: a shader without an argument
buffer produces the same reflection and the same SPIR-V as before, byte for byte. No host reads the
`ArgumentBuffer` entry yet: a host has to provide the buffer and an encoder with this layout.

## What an argument buffer is

Per the MSL specification (section 2.13), a struct passed as `constant S& s [[buffer(n)]]` or
`device S& s [[buffer(n)]]` is an argument buffer when it contains a texture, a sampler, or any member
with `[[id(k)]]`. A struct nested in it by value counts. Members are textures, samplers, pointers (buffers), plain data, and arrays of those. Textures
and samplers have no memory layout of their own: the app writes them into the buffer with an
`MTLArgumentEncoder` (or `MTLResourceID` values), and the GPU reads them from it.

mslc narrows that definition: a struct is an argument buffer when it has a texture or sampler member (its own or a
nested struct's) or a member of its own with `[[id]]`. A struct whose members are only pointers, with no `[[id]]`, is a plain buffer: it keeps the
existing lowering, in which the shader reads each pointer member's address from the buffer's memory (the
host writes addresses at the layout's offsets, 8 bytes each). The spec counts such a struct as an
argument buffer too, but a buffer of addresses needs no encoder and no flattening, and changing it would
move existing shaders. Adding one `[[id]]` to it gives it an `ArgumentBuffer` entry, which tells the host the ids.

## Decision: flatten the descriptors, read the rest from memory

Vulkan has no such object. mslc **flattens** textures and samplers: each becomes its own discrete
binding, exactly as if it had been declared as a top-level parameter, and the host binds it from the
resource its argument encoder recorded, keyed by `[[id]]`. Every other member (a pointer or data:
scalar, vector, packed vector, matrix, bool, enum, array or struct of plain data) is read from the argument
buffer's memory, and written when the pointer or reference to it is `device`, as a member of an ordinary
buffer struct is, so the host also binds that memory. Whatever such a struct lowers or refuses, this does.
The access forms are those of an ordinary buffer struct: `constant S& s` with `s.m`, and
`constant S* s` with `s->m`, `(*s).m` or `s[0].m`.

## (a) Binding assignment

An argument buffer with only textures and samplers takes no slot of its own: it does not become a
member of the binding-0 address block, and it has no `Buffer` reflection entry. One with any other
member is also an ordinary buffer: it has one address block member and a `Buffer` entry with the same
`metal_index`, `param_index` and `name` as its `ArgumentBuffer` entry. Its texture and sampler members
are placeholders in the SPIR-V struct (a `ulong` each) that the shader never reads. Bindings are
assigned per entry point:

- **Order.** Argument buffer parameters in parameter order; within one, members in declaration order,
  which is ascending `[[id]]` order (Apple requires ids to increase monotonically).
- **Texture and sampler members.** One descriptor binding each, in the entry point's own set
  (0 for vertex and kernel, 1 for fragment, as for every other binding). They are numbered from the
  next free binding after the top-level textures and samplers and before the constexpr samplers and
  framebuffer-fetch attachments, so the numbering of a shader without an argument buffer does not move.
  An array member is one binding with a descriptor count (stage 2).
- **Pointer members.** A `device T*` or `constant T*` member is the 64-bit address at its offset in the
  buffer's memory, followed as a pointer member of any buffer struct is. The app (or its encoder) writes
  the address there.
- **Data members.** At their offset in the buffer's memory.
- **Ids.** `[[id]]` is the key the host uses to find the encoded resource. A member without one takes
  one more than the largest id of the previous member (specification 2.13). An array member with id
  `k` and length `N` owns ids `k` to `k+N-1`; element `j` is id `k+j`. A matrix or vector takes one
  id. A struct member takes one per member, recursively, and an array of structs one per member of each
  element. An `[[id]]` inside a nested struct counts from the id of the member (or array element) that holds
  it, so `Bar { Foo foo1; Foo foo2; }` with ids 1 and 3 in `Foo` has ids 1, 3, 5 and 7.
- **Nested structs.** A nested struct (or array of structs) that holds, at any depth, a texture, sampler,
  pointer or `[[id]]` is flattened into its members: reflection lists one member per leaf, named by its path
  (`foo2.t1`, `materials[1].tex`, each element of an array of structs apart), with its own id and offset in
  the whole buffer. A nested struct of plain data is one `Data` member at its first id, and the ids inside it
  are not listed. An argument buffer is limited to 4096 listed members. An array of structs is indexed by an
  integer literal to reach a texture or sampler (a `constexpr` name or `2 - 1` is not folded there); any other index
  is refused, since it would need a descriptor stride a host does not know. Data and pointers in it take any index.

The descriptor types follow the top-level parameter of the same type: `texture2d<T>` (access sample or
read) is a `SampledImage`, `access::write` and `read_write` are a `StorageImage`, `texture_buffer` is
a `UniformTexelBuffer` or `StorageTexelBuffer`, `sampler` is a `Sampler`.

- **Helpers and local names.** A helper's `constant S&` parameter takes the buffer or a struct nested in it
  (an element of an array of structs by a literal index; `*s` and `s[0]` of a pointer to the buffer are the
  buffer). If the struct holds a texture or sampler, or is nested in such a buffer and holds pointers, the helper
  is emitted once per set of descriptors it is given, and takes the struct's address when the struct has pointers
  or data. A struct of plain data, with or without `[[id]]` members, is passed as a value. A `constant` or `device`
  reference or pointer local bound to such a place is another name for it, read only if it is to `const`; one
  that is not to `const` is refused on a `const` buffer. `device S&` helper parameters are not
  lowered.

## (b) Reflection

One new binding entry per argument buffer parameter, in parameter order, after the entry point's
textures and samplers in `bindings`:

```json
{ "kind": "ArgumentBuffer", "metal_index": 1, "param_index": 1, "name": "material",
  "address_space": "constant", "encoded_length": 24, "alignment": 8, "requires": [ "buffer_memory" ],
  "members": [
    { "name": "albedo", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8,
      "descriptor": { "set": 1, "binding": 1 }, "descriptor_type": "SampledImage",
      "texture_access": "Sample" },
    { "name": "linear", "kind": "Sampler", "id": 2, "array_length": 1, "offset": 8, "size": 8,
      "descriptor": { "set": 1, "binding": 3 }, "descriptor_type": "Sampler" },
    { "name": "tints", "kind": "Pointer", "id": 3, "array_length": 1, "offset": 16, "size": 8,
      "descriptor": { "set": 1, "binding": 0 }, "descriptor_type": "Address", "access": "Read" }
  ] }
```

- `metal_index` is the `[[buffer(n)]]` index the app binds the argument buffer at (an attribute-less
  buffer parameter takes the lowest free index, as for any other buffer). `param_index` and `name` are
  as for other kinds. `address_space` is `constant` or `device`.
- Per member: `kind` is `Texture`, `Sampler`, `Pointer` or `Data`; `id` is the `[[id]]` of element 0;
  `array_length` is 1 for a non-array member and N for an array (the product of its dimensions);
  a `Data` member carries `type` (the element's, as MSL spells it, an enum as its underlying type) and,
  for an array, `array_stride` (bytes between consecutive elements), and has no descriptor. Of the others,
  `descriptor` is `{set, binding}`; `descriptor_type` is `SampledImage`, `StorageImage`,
  `UniformTexelBuffer`, `StorageTexelBuffer`, `Sampler` or `Address`; a `Texture` carries
  `texture_access` (`Sample`, `Read`, `Write`, `ReadWrite`), as the top-level kind does; a `Pointer`
  carries `access` (`Read` for `constant` or `const` pointee, else `ReadWrite`); its `descriptor` is the
  address block's `{set, 0}`, and it has no block member of its own.
- **Memory layout.** The C layout of the struct, with a texture or sampler handle as 8 bytes aligned to
  8 and an array of them as 8 bytes per element (so a `float3` takes 16 bytes). The offset is not `id * 8` (ids may be sparse; they name
  the slot, not the byte). Per member `offset` and `size` in bytes; per argument buffer `alignment` (the
  largest member's, with a member's `alignas`) and `encoded_length` (the end of the last member rounded up
  to it). These are the offsets the shader reads at, and `sizeof` and `alignof` in the shader give the same
  two numbers, except for an `alignas` on the struct itself: the reflection leaves it out, as
  `MTLArgumentEncoder` does. A member's `alignas` is reported, also from a nested struct, where Apple differs:
  for `struct Mid { texture2d<float> t; Inner in; alignas(32) float a; }` with a `float3` in `Inner`, in
  `struct S { int h; Mid m[2]; }`, `MTLArgumentEncoder` has mslc's offsets and ids but reports
  `encodedLength` 208 and `alignment` 16. mslc reports the shader's 224 and 32: the shader steps from one `S`
  to the next by `sizeof`, so a host that spaces or sizes by `encoded_length` must get 224, and the larger
  length and alignment are safe where 208 and 16 would also do. The
  specification does not define the layout; `MTLArgumentEncoder` has been compared with it for handles, pointers
  and the data members of a few structs, so other layouts with data members are mslc's choice.
- **`requires`** lists what a host must do beyond binding each member's descriptor. It is absent when
  there is nothing. The one value is `buffer_memory`: allocate `encoded_length` bytes at `alignment`, bind
  them as the `Buffer` entry of the same `metal_index`, and have every non-handle member written at its
  `offset` (a pointer as the buffer's device address).
- A host **must refuse** an `ArgumentBuffer` entry it does not support: the kind itself, a member `kind`
  or a `requires` value. Skipping it and binding the `Buffer` entry of the same `metal_index` would run the
  shader with unbound textures or wrong data. `reflection_version` stays 2.

## Stage 2: arrays of resources (descriptor indexing)

`array<texture2d<float>, N> t [[id(k)]]` and `array<sampler, N> s [[id(k)]]` (and arrays of storage
textures and texel buffers) become one UniformConstant variable of an `OpTypeArray` of N elements at
one binding, with descriptor count N. `array_length` is N in the reflection.

- A constant index (a literal or any constant expression that folds) lowers to an access chain with that index;
  one outside the array is an error.
- Any other index is dynamic, and is decorated `NonUniform` (the index, the access chain, and the
  loaded image or sampler), because MSL allows a non-uniform index unless `uniform<T>` says
  otherwise, and a `[[flat]]` stage input is not dynamically uniform.
- Capabilities, declared only when used: `ShaderNonUniform` plus `SampledImageArrayNonUniformIndexing`
  (sampled images and samplers), `StorageImageArrayNonUniformIndexing`, and
  `UniformTexelBufferArrayNonUniformIndexing` or `StorageTexelBufferArrayNonUniformIndexing`.
  A constant-only use declares none. The module is SPIR-V 1.5, where these are core: no extension.
- **Host device features** (VkPhysicalDeviceVulkan12Features) for a shader with a dynamic index:
  `shaderSampledImageArrayNonUniformIndexing` (sampled image and sampler arrays),
  `shaderStorageImageArrayNonUniformIndexing`, `shaderUniformTexelBufferArrayNonUniformIndexing`,
  `shaderStorageTexelBufferArrayNonUniformIndexing` as the arrays used; and for the descriptor set
  layout `descriptorBindingPartiallyBound` (set VK_DESCRIPTOR_BINDING_PARTIALLY_BOUND_BIT on array
  bindings, since an app encodes only the ids it uses). Core feature `shaderSampledImageArrayDynamicIndexing`
  (and the storage and texel-buffer variants) is required too.
- **Host limits.** The descriptor count is the declared N, so the per-stage limits must cover it:
  `maxPerStageDescriptorSampledImages`, `maxPerStageDescriptorSamplers` (the guaranteed minimum is
  small, so a 512 sampler array can exceed it), the matching `...UpdateAfterBind` limits if the layout
  uses UPDATE_AFTER_BIND, and `maxDescriptorSetSampledImages`. Lavapipe supports all of this.

## Arrays as entry point parameters

`array<texture2d<float>, N> t [[texture(k)]]` and `array<sampler, N> s [[sampler(k)]]` as parameters (MSL 2.12.1)
are lowered like a stage 2 member: one variable of an array of N at one binding, with descriptor count N, and
the same indexing rules, capabilities, device features and limits. The array takes the Metal indices `k` to
`k+N-1`; without an attribute it takes the first run of N free ones.

The reflection has one entry for the whole array, of a kind of its own, so that a host that binds one
descriptor per entry refuses it instead of building a layout the module does not fit (darling-metal rejects the
whole library's reflection, not only that function):

```json
{ "kind": "TextureArray", "array_length": 4, "metal_index": 0, "descriptor": { "set": 0, "binding": 1 },
  "texture_access": "Sample", "param_index": 1, "name": "t" }
{ "kind": "SamplerArray", "array_length": 2, "metal_index": 0, "descriptor": { "set": 0, "binding": 2 },
  "param_index": 2, "name": "s" }
```

What a host has to do: read the two kinds and `array_length`; declare the binding with `descriptorCount` N and
`VK_DESCRIPTOR_BINDING_PARTIALLY_BOUND_BIT`; write element `j` with the
texture or sampler set at index `metal_index + j`; set the `texture_flags` bits of each of those indices, when the
function has the block; and count N descriptors in the pool and in the per-stage limits. A texture buffer array has
the kind `TextureBufferArray` and a `descriptor_type`. Indium and Darling's Metal use this mapping.

## (c) Refused, each with an error naming the construct

Apple rejects (mslc also rejects): the same `[[id]]` on two members, non-increasing ids,
"cannot assign resource locations".

mslc refuses what Apple accepts:

- A member in a union or with `[[function_constant]]`.
- A pointer member to an argument buffer (`device Textures* textures`), and a C array of pointers.
- A texture or sampler in an array of structs indexed by a value that is not a literal (also a loop
  variable or a function constant), and using a nested struct that holds textures, samplers, pointers or
  `[[id]]` members as a value (copying it).
- Indexing a pointer to an argument buffer past element 0 (`resArray[3]`, Tier 2 indexing), an argument
  buffer by value, or in `thread` or `threadgroup` space.
- Using the argument buffer as a value: copying the whole of it or a struct in it, assigning into a texture or
  sampler member (`dst.a = src.d`), and passing it to anything but a helper's `constant S&` parameter (an
  overloaded, template or member function, or a by-value or pointer parameter).
- A C array of textures or samplers (`texture2d<float> t[4]`; write `array<T, N>`), an array of
  pointers, and a resource member that is not a texture, a sampler, an `array<T, N>` of those, or a
  pointer in `device` or `constant` space.
