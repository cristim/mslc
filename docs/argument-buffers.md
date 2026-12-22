# Argument buffers

Status: design, implemented in two stages (issue #450 flattening, issue #451 resource arrays). The
reflection described here is additive: a shader without an argument buffer produces the same
reflection and the same SPIR-V as before, byte for byte.

## What an argument buffer is

Per the MSL specification (section 2.13), a struct passed as `constant S& s [[buffer(n)]]` or
`device S& s [[buffer(n)]]` is an argument buffer when it contains a texture, a sampler, or any member
with `[[id(k)]]`. Members are textures, samplers, pointers (buffers), and arrays of those. Textures
and samplers have no memory layout of their own: the app writes them into the buffer with an
`MTLArgumentEncoder` (or `MTLResourceID` values), and the GPU reads them from it.

mslc narrows that definition: a struct is flattened when it has a texture or sampler member or any member
with `[[id]]`. A struct whose members are only pointers, with no `[[id]]`, is a plain buffer: it keeps the
existing lowering, in which the shader reads each pointer member's address from the buffer's memory (the
host writes addresses at the layout's offsets, 8 bytes each). The spec counts such a struct as an
argument buffer too, but a buffer of addresses needs no encoder and no flattening, and changing it would
move existing shaders. Adding one `[[id]]` to it flattens it, and the host then binds the pointer by id.

## Decision: flatten

Vulkan has no such object, and the host (indium) already records what the app encodes. mslc therefore
**flattens** an argument buffer: every member becomes its own discrete binding, exactly as if it had
been declared as a top-level parameter. The shader never reads the argument buffer's memory. The host
binds each member from the resource table its argument encoder recorded, keyed by `[[id]]`.

## (a) Binding assignment

An argument buffer parameter takes no slot of its own: it does not become a member of the binding-0
address block, and it has no `Buffer` reflection entry. Its members are assigned, per entry point:

- **Order.** Argument buffer parameters in parameter order; within one, members in declaration order,
  which is ascending `[[id]]` order (Apple requires ids to increase monotonically).
- **Texture and sampler members.** One descriptor binding each, in the entry point's own set
  (0 for vertex and kernel, 1 for fragment, as for every other binding). They are numbered from the
  next free binding after the top-level textures and samplers and before the constexpr samplers and
  framebuffer-fetch attachments, so the numbering of a shader without an argument buffer does not move.
  An array member is one binding with a descriptor count (stage 2).
- **Pointer members.** A `device T*` or `constant T*` member is one member of the binding-0 address
  block, exactly like a pointer parameter: its `member` index follows the parameter-order numbering
  of every earlier buffer parameter and argument buffer pointer member. The host writes into that block
  member the address of the buffer the app encoded at that `[[id]]`. Reflection says which block member.
- **Ids.** `[[id]]` is the key the host uses to find the encoded resource. A member without one takes
  one more than the largest id of the previous member (specification 2.13). An array member with id
  `k` and length `N` owns ids `k` to `k+N-1`; element `j` is id `k+j`.

The descriptor types follow the top-level parameter of the same type: `texture2d<T>` (access sample or
read) is a `SampledImage`, `access::write` and `read_write` are a `StorageImage`, `texture_buffer` is
a `UniformTexelBuffer` or `StorageTexelBuffer`, `sampler` is a `Sampler`.

## (b) Reflection

One new binding entry per argument buffer parameter, in parameter order, after the entry point's
textures and samplers in `bindings`:

```json
{ "kind": "ArgumentBuffer", "metal_index": 1, "param_index": 1, "name": "material",
  "address_space": "constant", "encoded_length": 24, "alignment": 8,
  "members": [
    { "name": "albedo", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8,
      "descriptor": { "set": 1, "binding": 1 }, "descriptor_type": "SampledImage",
      "texture_access": "Sample" },
    { "name": "linear", "kind": "Sampler", "id": 2, "array_length": 1, "offset": 8, "size": 8,
      "descriptor": { "set": 1, "binding": 3 }, "descriptor_type": "Sampler" },
    { "name": "tints", "kind": "Pointer", "id": 3, "array_length": 1, "offset": 16, "size": 8,
      "descriptor": { "set": 1, "binding": 0 }, "descriptor_type": "Address",
      "member": 0, "access": "Read" }
  ] }
```

- `metal_index` is the `[[buffer(n)]]` index the app binds the argument buffer at (an attribute-less
  buffer parameter takes the lowest free index, as for any other buffer). `param_index` and `name` are
  as for other kinds. `address_space` is `constant` or `device`.
- Per member: `kind` is `Texture`, `Sampler` or `Pointer`; `id` is the `[[id]]` of element 0;
  `array_length` is 1 for a non-array member and N for an array (ids `id` to `id+N-1`);
  `descriptor` is `{set, binding}`; `descriptor_type` is `SampledImage`, `StorageImage`,
  `UniformTexelBuffer`, `StorageTexelBuffer`, `Sampler` or `Address`; a `Texture` carries
  `texture_access` (`Sample`, `Read`, `Write`, `ReadWrite`), as the top-level kind does; a `Pointer`
  carries `member` (its index in the address block, whose descriptor is `{set, 0}`) and `access`
  (`Read` for `constant` or `const` pointee, else `ReadWrite`).
- **Memory layout.** The shader never reads the buffer, but the host writes it, so the layout is
  reflected and follows Metal's `MTLArgumentEncoder` (checked against `newArgumentEncoderWithBufferIndex:`):
  members are packed in declaration order, 8 bytes per element (a texture, sampler or pointer is 8 bytes
  aligned to 8), an array member is `array_length` consecutive elements, and the offset is not `id * 8`
  (ids may be sparse; they name the slot, not the byte). Per member `offset` and `size` (bytes, `size` =
  8 * `array_length`; element j of an array is at `offset + 8 * j`); per argument buffer `encoded_length`
  (the sum of the sizes) and `alignment` (8).
- A consumer that does not know `ArgumentBuffer` cannot bind the shader. darling-metal does not skip the entry: it
  rejects a kind it does not know, and with it the whole library's reflection. `reflection_version` stays 2.
- The host fills the address block: member `member` of the block holds the address of the pointer
  member's buffer, alongside the block members of the plain `Buffer` entries.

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

What a host has to do (indium and darling-metal do not yet): read the two kinds and `array_length`; declare
the binding with `descriptorCount` N and `VK_DESCRIPTOR_BINDING_PARTIALLY_BOUND_BIT`; write element `j` with the
texture or sampler set at index `metal_index + j`; set the `texture_flags` bits of each of those indices, when the
function has the block; and count N descriptors in the pool and in the per-stage limits. A texture buffer array has
the kind `TextureBufferArray` and a `descriptor_type`.

## (c) Refused, each with an error naming the construct

Apple rejects (mslc also rejects): the same `[[id]]` on two members, non-increasing ids,
"cannot assign resource locations".

mslc refuses what Apple accepts, because flattening cannot express it:

- A data member (scalar, vector, matrix, plain struct) in an argument buffer: there is no binding
  to carry it, since the shader does not read the buffer's memory.
- An argument buffer nested in another (struct member whose type is an argument buffer), a pointer
  member to an argument buffer (`device Textures* textures`), an array of structs, and a C array of
  pointers.
- A pointer parameter to an argument buffer (`constant Resources* resArray [[buffer(0)]]`, Tier 2
  indexing), an argument buffer by value, or in `thread` or `threadgroup` space.
- Using the argument buffer as a value: passing it to a helper function, copying it or a member out of
  it, or assigning into it (`dst.a = src.d`).
- A C array of textures or samplers (`texture2d<float> t[4]`; write `array<T, N>`), an array of
  pointers, and a resource member that is not a texture, a sampler, an `array<T, N>` of those, or a
  pointer in `device` or `constant` space.
