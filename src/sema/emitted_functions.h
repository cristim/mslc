#pragma once

#include "sema/emitter.h"

#include <functional>

namespace mslc {

// The bodies of the module once every function has one, for what only they show: which places a function writes
// through a pointer parameter, and what runs after what (cristim/mslc#551, #574).
class EmittedFunctions {
public:
	// Constant indices and members along the way from a variable; kUnknown for any other index.
	using Path = std::vector<uint64_t>;
	static constexpr uint64_t kUnknown = ~uint64_t(0);
	struct Place {
		Id root = InvalidId;
		Path path;
	};

	std::vector<spirv::Instruction> code;
	std::map<Id, size_t> begins, results, labels;
	std::set<Id> parameters;

	// "copyPlaces" maps each temporary a reference argument is passed through to the place it stands for.
	EmittedFunctions(spirv::Builder& builder, TypeTable& types, const std::map<Id, Id>& copyPlaces);
	// Puts the code back.
	~EmittedFunctions();

	Place place(Id pointer) const;
	bool isPointer(Id value) const;
	// The instruction that defines a value, when it is one of a function body.
	const spirv::Instruction* definition(Id value) const;
	// One past the last instruction of a function, and its parameters in order.
	size_t end(size_t begin) const;
	Id parameter(Id function, size_t index) const;
	bool hasBody(Id function) const;

	// Calls "write" for each pointer the instruction at "i" writes, with the path below it that is written.
	void forWrites(size_t i, const std::function<void(Id, const Path&)>& write);
	// Where a function writes what parameter "index" points to. Empty when it does not.
	const std::set<Path>& writtenPaths(Id function, size_t index);
	// The parts of the value at "i" that its users read.
	std::set<Path> readPaths(size_t i) const;
	// Whether the instruction at "later" can run after the one at "earlier", both of one function.
	bool follows(size_t earlier, size_t later) const;

private:
	spirv::Builder& _builder;
	TypeTable& _types;
	const std::map<Id, Id>& _copyPlaces;
	std::map<Id, uint64_t> _constants;
	std::map<std::pair<Id, size_t>, std::set<Path>> _written;

	std::set<Path> storedPaths(const spirv::Instruction& store) const;
};

}
