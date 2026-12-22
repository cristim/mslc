#include "sema/emitted_functions.h"

namespace mslc {

EmittedFunctions::EmittedFunctions(spirv::Builder& builder, TypeTable& types, const std::map<Id, Id>& copyPlaces):
	code(builder.takeFunctionsFrom(0)), _builder(builder), _types(types), _copyPlaces(copyPlaces),
	_constants(builder.constantValues()) {
	for (size_t i = 0; i < code.size(); ++i) {
		const uint16_t opcode = code[i].opcode;
		const std::vector<uint32_t>& words = code[i].words;
		if (opcode == spirv::OpLabel) {
			labels[words[0]] = i;
		}
		if (opcode == spirv::OpStore || opcode == spirv::OpCopyMemory || opcode == spirv::OpBranchConditional
			|| opcode == spirv::OpSelectionMerge || opcode == spirv::OpLoopMerge || opcode == spirv::OpSwitch
			|| words.size() < 2) {
			continue;
		}
		results[words[1]] = i;
		if (opcode == spirv::OpFunction) {
			begins[words[1]] = i;
		} else if (opcode == spirv::OpFunctionParameter) {
			parameters.insert(words[1]);
		}
	}
}

EmittedFunctions::~EmittedFunctions() {
	_builder.appendFunctions(std::move(code));
}

const spirv::Instruction* EmittedFunctions::definition(Id value) const {
	const auto found = results.find(value);
	return found == results.end() ? nullptr : &code[found->second];
}

bool EmittedFunctions::isPointer(Id value) const {
	return _types.storageClassOf(_builder.typeOf(value)).has_value();
}

EmittedFunctions::Place EmittedFunctions::place(Id pointer) const {
	Place result { pointer, {} };
	for (;;) {
		if (const auto copied = _copyPlaces.find(result.root); copied != _copyPlaces.end()) {
			result.root = copied->second;
			continue;
		}
		const spirv::Instruction* chain = definition(result.root);
		if (!chain || (chain->opcode != spirv::OpAccessChain && chain->opcode != spirv::OpInBoundsAccessChain
				&& chain->opcode != spirv::OpPtrAccessChain)) {
			return result;
		}
		if (chain->opcode == spirv::OpPtrAccessChain) {
			result.path.clear(); // a stepped pointer: anywhere in what it points into
		} else {
			Path steps;
			for (size_t j = 3; j < chain->words.size(); ++j) {
				const auto constant = _constants.find(chain->words[j]);
				steps.push_back(constant == _constants.end() ? kUnknown : constant->second);
			}
			result.path.insert(result.path.begin(), steps.begin(), steps.end());
		}
		result.root = chain->words[2];
	}
}

size_t EmittedFunctions::end(size_t begin) const {
	while (begin < code.size() && code[begin].opcode != spirv::OpFunctionEnd) {
		++begin;
	}
	return begin;
}

Id EmittedFunctions::parameter(Id function, size_t index) const {
	const auto begin = begins.find(function);
	if (begin == begins.end()) {
		return InvalidId;
	}
	for (size_t i = begin->second, last = end(i), seen = 0; i < last; ++i) {
		if (code[i].opcode == spirv::OpFunctionParameter && seen++ == index) {
			return code[i].words[1];
		}
	}
	return InvalidId;
}

bool EmittedFunctions::hasBody(Id function) const {
	const auto begin = begins.find(function);
	if (begin == begins.end()) {
		return false;
	}
	for (size_t i = begin->second, last = end(i); i < last; ++i) {
		if (code[i].opcode == spirv::OpLabel) {
			return true;
		}
	}
	return false;
}

// The components a store to a vector changes, when its value is the vector itself with some replaced, as
// v.x = e and v.xy = e are lowered; otherwise the whole of what it points to.
std::set<EmittedFunctions::Path> EmittedFunctions::storedPaths(const spirv::Instruction& store) const {
	const Id pointer = store.words[0];
	Id value = store.words[1];
	const std::set<Path> whole { Path() };
	const auto isThePlace = [&](Id id) {
		const spirv::Instruction* load = definition(id);
		return load && load->opcode == spirv::OpLoad && load->words[2] == pointer;
	};
	if (_types.vectorWidth(_builder.typeOf(value)) <= 1) {
		return whole;
	}
	std::set<Path> components;
	for (const spirv::Instruction* made = definition(value); made; made = definition(value)) {
		if (made->opcode == spirv::OpCompositeInsert && made->words.size() == 5) {
			components.insert({ made->words[4] });
			value = made->words[3];
		} else if (made->opcode == spirv::OpVectorShuffle && isThePlace(made->words[2])) {
			for (size_t k = 0; k + 4 < made->words.size(); ++k) {
				if (made->words[k + 4] != k) {
					components.insert({ k });
				}
			}
			return components;
		} else {
			break;
		}
	}
	return isThePlace(value) && !components.empty() ? components : whole;
}

void EmittedFunctions::forWrites(size_t i, const std::function<void(Id, const Path&)>& write) {
	const uint16_t opcode = code[i].opcode;
	const std::vector<uint32_t>& words = code[i].words;
	if (opcode == spirv::OpStore || opcode == spirv::OpCopyMemory || opcode == spirv::OpAtomicStore) {
		// Filling a temporary writes nothing, and a copy back writes only if the call it was passed to did.
		if (_copyPlaces.count(words[0])) {
			return;
		}
		const spirv::Instruction* value = opcode == spirv::OpStore ? definition(words[1]) : nullptr;
		if (value && value->opcode == spirv::OpLoad && _copyPlaces.count(value->words[2])) {
			return;
		}
		for (const Path& below: opcode == spirv::OpStore ? storedPaths(code[i]) : std::set<Path> { Path() }) {
			write(words[0], below);
		}
	} else if (opcode >= spirv::OpAtomicExchange && opcode <= spirv::OpAtomicXor) {
		write(words[2], Path());
	} else if (opcode == spirv::OpExtInst) {
		for (size_t j = 4; j < words.size(); ++j) {
			if (isPointer(words[j])) {
				write(words[j], Path());
			}
		}
	} else if (opcode == spirv::OpFunctionCall) {
		for (size_t j = 3; j < words.size(); ++j) {
			if (isPointer(words[j])) {
				for (const Path& below: writtenPaths(words[2], j - 3)) {
					write(words[j], below);
				}
			}
		}
	}
}

const std::set<EmittedFunctions::Path>& EmittedFunctions::writtenPaths(Id function, size_t index) {
	const auto [known, fresh] = _written.emplace(std::make_pair(function, index), std::set<Path>());
	if (!fresh) {
		return known->second;
	}
	const Id own = parameter(function, index);
	std::set<Path> found;
	// A function another library defines may write whatever it is given.
	if (own == InvalidId || !hasBody(function)) {
		found.insert(Path());
	} else {
		for (size_t i = begins.at(function), last = end(i); i < last; ++i) {
			forWrites(i, [&](Id pointer, const Path& below) {
				Place written = place(pointer);
				if (written.root == own) {
					written.path.insert(written.path.end(), below.begin(), below.end());
					found.insert(written.path);
				}
			});
		}
	}
	return known->second = std::move(found);
}

std::set<EmittedFunctions::Path> EmittedFunctions::readPaths(size_t i) const {
	const Id value = code[i].words[1];
	std::set<Path> read;
	size_t begin = i;
	while (begin > 0 && code[begin].opcode != spirv::OpFunction) {
		--begin;
	}
	for (size_t user = begin, last = end(i); user < last; ++user) {
		const uint16_t opcode = code[user].opcode;
		const std::vector<uint32_t>& words = code[user].words;
		if (user == i) {
			continue;
		}
		if (opcode == spirv::OpCompositeExtract && words[2] == value) {
			for (Path below: readPaths(user)) {
				below.insert(below.begin(), words.begin() + 3, words.end());
				read.insert(std::move(below));
			}
		} else if (opcode == spirv::OpVectorShuffle && (words[2] == value || words[3] == value)) {
			const uint32_t width = _types.vectorWidth(_builder.typeOf(words[2]));
			for (size_t j = 4; j < words.size(); ++j) {
				if (words[j] < width && words[2] == value) {
					read.insert({ words[j] });
				} else if (words[j] >= width && words[3] == value) {
					read.insert({ words[j] - width });
				}
			}
		} else if (std::find(words.begin(), words.end(), value) != words.end()) {
			read.insert(Path());
		}
	}
	return read;
}

bool EmittedFunctions::follows(size_t earlier, size_t later) const {
	const auto block = [&](size_t i) {
		while (i > 0 && code[i].opcode != spirv::OpLabel) {
			--i;
		}
		return i;
	};
	const size_t from = block(earlier), to = block(later);
	if (from == to && later > earlier) {
		return true;
	}
	std::vector<size_t> open { from };
	std::set<size_t> seen;
	while (!open.empty()) {
		size_t i = open.back();
		open.pop_back();
		std::vector<Id> next;
		for (++i; i < code.size(); ++i) {
			const uint16_t opcode = code[i].opcode;
			const std::vector<uint32_t>& words = code[i].words;
			if (opcode == spirv::OpBranch) {
				next = { words[0] };
			} else if (opcode == spirv::OpBranchConditional) {
				next = { words[1], words[2] };
			} else if (opcode == spirv::OpSwitch) {
				next = { words[1] };
				for (size_t j = 3; j < words.size(); j += 2) {
					next.push_back(words[j]);
				}
			} else if (opcode != spirv::OpReturn && opcode != spirv::OpReturnValue && opcode != spirv::OpUnreachable
				&& opcode != spirv::OpKill && opcode != spirv::OpFunctionEnd) {
				continue;
			}
			break;
		}
		for (const Id label: next) {
			const auto found = labels.find(label);
			if (found != labels.end() && seen.insert(found->second).second) {
				if (found->second == to) {
					return true;
				}
				open.push_back(found->second);
			}
		}
	}
	return false;
}

}
