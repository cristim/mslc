# Copyright (C) 2026 Lubos Dolezel

file(MAKE_DIRECTORY "${OUT_DIR}")
execute_process(COMMAND "${TEST}" "${OUT_DIR}" RESULT_VARIABLE status)
if(NOT status EQUAL 0)
	message(FATAL_ERROR "source library API test failed with status ${status}")
endif()
foreach(module base member attr swizzle fconst argname overload samekernel entry-stages sharedstruct namespace template
		signature-alias signature-enum signature-pointer signature-reference signature-array signature-resources
		library-fconst lookup pointers render tier2-imageblock mesh-source-library)
	execute_process(COMMAND "${SPIRV_VAL}" --target-env vulkan1.3 "${OUT_DIR}/${module}.spv"
		RESULT_VARIABLE status OUTPUT_VARIABLE output ERROR_VARIABLE output)
	if(NOT status EQUAL 0)
		message(FATAL_ERROR "${module}.spv is invalid:\n${output}")
	endif()
endforeach()
