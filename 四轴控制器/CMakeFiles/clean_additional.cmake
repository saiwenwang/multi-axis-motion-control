# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\Motorclosedloop_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\Motorclosedloop_autogen.dir\\ParseCache.txt"
  "Motorclosedloop_autogen"
  )
endif()
