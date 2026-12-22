#include "sema/emitted_functions.h"

#include <tuple>

namespace mslc {

namespace {

using Path = EmittedFunctions::Path;

// Whether two paths below one variable may name a common part of it.
bool overlap(const Path& a, const Path& b) {
	for (size_t k = 0; k < a.size() && k < b.size(); ++k) {
		if (a[k] != b[k] && a[k] != EmittedFunctions::kUnknown && b[k] != EmittedFunctions::kUnknown) {
			return false;
		}
	}
	return true;
}

Path joined(Path first, const Path& second) {
	first.insert(first.end(), second.begin(), second.end());
	return first;
}

}

// A "const thread T &" parameter is passed as a copy of its argument, so where the same object is also passed by
// pointer, a write through that is not seen (cristim/mslc#574). Refused is a call whose callee may write a part
// of the object and afterwards read that part of the copy.
void Emitter::checkAliasedArguments() {
	if (std::none_of(_emittedHelpers.begin(), _emittedHelpers.end(),
			[](const auto& helper) { return !helper.second.constReferences.empty(); })) {
		return;
	}
	std::string refused;
	{
		EmittedFunctions functions(_builder, _types, _copyPlaces);
		const std::vector<spirv::Instruction>& code = functions.code;
		// The place a value was loaded from, when it is the load of one.
		const auto loadedFrom = [&](Id value) -> std::optional<EmittedFunctions::Place> {
			const spirv::Instruction* load = functions.definition(value);
			if (!load || load->opcode != spirv::OpLoad) {
				return std::nullopt;
			}
			return functions.place(load->words[2]);
		};
		// Calls "read" for each part of the variable "copy" that the body of "function" reads, and where.
		const auto forReads = [&](Id function, Id copy, const std::function<void(size_t, const Path&)>& read) {
			const size_t begin = functions.begins.at(function), end = functions.end(begin);
			for (size_t at = begin; at < end; ++at) {
				const uint16_t opcode = code[at].opcode;
				const std::vector<uint32_t>& words = code[at].words;
				if (opcode == spirv::OpLoad) {
					const EmittedFunctions::Place loaded = functions.place(words[2]);
					if (loaded.root == copy) {
						for (const Path& part: functions.readPaths(at)) {
							read(at, joined(loaded.path, part));
						}
					}
				} else if (opcode == spirv::OpFunctionCall || opcode == spirv::OpExtInst
						|| opcode == spirv::OpCopyMemory) {
					// An array of the copy passed on by pointer is read where it goes.
					const size_t first = opcode == spirv::OpCopyMemory ? 1 : opcode == spirv::OpExtInst ? 4 : 3;
					for (size_t k = first; k < words.size(); ++k) {
						if (functions.isPointer(words[k])) {
							const EmittedFunctions::Place passed = functions.place(words[k]);
							if (passed.root == copy) {
								read(at, passed.path);
							}
						}
					}
				}
			}
		};
		// Whether what runs between loading argument "i" and the call writes a part of it that the callee reads:
		// a later argument of the same call does, and C++ reads the object only in the callee.
		const auto writtenByArguments = [&](size_t at, size_t i, const EmittedFunctions::Place& value) {
			const std::vector<uint32_t>& words = code[at].words;
			std::vector<Path> written;
			for (size_t k = functions.results.at(words[3 + i]) + 1; k < at; ++k) {
				functions.forWrites(k, [&](Id target, const Path& below) {
					const EmittedFunctions::Place to = functions.place(target);
					if (to.root == value.root) {
						const Path path = joined(to.path, below);
						if (overlap(value.path, path)) {
							written.push_back(path);
						}
					}
				});
			}
			if (written.empty()) {
				return false;
			}
			const Id copy = _emittedHelpers.at(words[2]).constReferences.at(i);
			if (copy == InvalidId || !functions.hasBody(words[2])) {
				return true;
			}
			bool found = false;
			forReads(words[2], copy, [&](size_t, const Path& read) {
				for (const Path& path: written) {
					found = found || overlap(joined(value.path, read), path);
				}
			});
			return found;
		};
		std::set<std::tuple<Id, size_t, size_t>> active;
		std::function<bool(Id, size_t, const Path&, size_t, const Path&)> conflicts;
		// Whether the call at "at" passes on both what is at "isCopy" and what is at "isPointer", conflicting.
		const auto passesOn = [&](size_t at, Id copy, const Path& copyPath, Id pointer, const Path& pointerPath) {
			const std::vector<uint32_t>& words = code[at].words;
			const auto callee = _emittedHelpers.find(words[2]);
			if (callee == _emittedHelpers.end()) {
				return false;
			}
			for (const auto& [i, variable]: callee->second.constReferences) {
				const auto value = loadedFrom(words.at(3 + i));
				if (!value || value->root != copy) {
					continue;
				}
				for (size_t j = 0; j + 3 < words.size(); ++j) {
					if (j == i || !functions.isPointer(words[j + 3])) {
						continue;
					}
					const EmittedFunctions::Place other = functions.place(words[j + 3]);
					if (other.root == pointer && conflicts(words[2], i, joined(copyPath, value->path), j,
							joined(pointerPath, other.path))) {
						return true;
					}
				}
			}
			return false;
		};
		// Whether "function" may write through parameter "j" and then read the copy that parameter "i" is,
		// the two standing for "copyPath" and "pointerPath" below one variable.
		conflicts = [&](Id function, size_t i, const Path& copyPath, size_t j, const Path& pointerPath) {
			const auto& references = _emittedHelpers.at(function).constReferences;
			const Id copy = references.at(i);
			const Id pointer = functions.parameter(function, j);
			if (copy == InvalidId || pointer == InvalidId || !functions.hasBody(function)) {
				return true; // defined by another library
			}
			if (!active.insert({ function, i, j }).second) {
				return false;
			}
			const size_t begin = functions.begins.at(function), end = functions.end(begin);
			std::vector<std::pair<size_t, Path>> writes;
			for (size_t at = begin; at < end; ++at) {
				functions.forWrites(at, [&](Id target, const Path& below) {
					const EmittedFunctions::Place written = functions.place(target);
					if (written.root == pointer) {
						writes.emplace_back(at, joined(joined(pointerPath, written.path), below));
					}
				});
			}
			const auto readsWritten = [&](size_t at, const Path& read) {
				return std::any_of(writes.begin(), writes.end(), [&](const std::pair<size_t, Path>& write) {
					return overlap(read, write.second) && functions.follows(write.first, at);
				});
			};
			bool found = false;
			for (size_t at = begin; at < end && !found; ++at) {
				found = code[at].opcode == spirv::OpFunctionCall && passesOn(at, copy, copyPath, pointer, pointerPath);
			}
			forReads(function, copy, [&](size_t at, const Path& read) {
				found = found || readsWritten(at, joined(copyPath, read));
			});
			active.erase({ function, i, j });
			return found;
		};
		for (size_t at = 0; at < code.size() && refused.empty(); ++at) {
			if (code[at].opcode != spirv::OpFunctionCall) {
				continue;
			}
			const std::vector<uint32_t>& words = code[at].words;
			const auto callee = _emittedHelpers.find(words[2]);
			if (callee == _emittedHelpers.end()) {
				continue;
			}
			for (const auto& [i, variable]: callee->second.constReferences) {
				const auto value = loadedFrom(words.at(3 + i));
				const auto named = [&](size_t index) {
					const std::string& name = callee->second.names.at(index);
					return name == "this" ? std::string("the object it is called on") : "\"" + name + "\"";
				};
				if (value && writtenByArguments(at, i, *value)) {
					refused = "the call to \"" + callee->second.function + "\" writes the object passed as " + named(i)
						+ " while it evaluates a later argument, and then reads " + named(i)
						+ ", which mslc passes as a copy made before that; copy the argument for " + named(i)
						+ " to a local first";
				}
				for (size_t j = 0; value && refused.empty() && j + 3 < words.size(); ++j) {
					if (j == i || !functions.isPointer(words[j + 3])) {
						continue;
					}
					const EmittedFunctions::Place other = functions.place(words[j + 3]);
					if (value->root != other.root || !overlap(value->path, other.path)
							|| functions.writtenPaths(words[2], j).empty()
							|| !conflicts(words[2], i, value->path, j, other.path)) {
						continue;
					}
					refused = "the call to \"" + callee->second.function + "\" passes one object as " + named(i)
						+ " and as " + named(j) + ", and writes it through " + named(j) + " before it reads "
						+ named(i) + ", which mslc passes as a copy; copy the argument for " + named(i)
						+ " to a local first";
				}
			}
		}
	}
	if (!refused.empty()) {
		throw CompileError(refused);
	}
}

}
