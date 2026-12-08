project "irrlicht"
    kind "StaticLib"

    includedirs { "include", JPEG_INCLUDE_DIR, PNG_INCLUDE_DIR, ZLIB_INCLUDE_DIR }

    exceptionhandling "Off"
    rtti "Off"
    dofile("defines.lua")

    files {
        "include/*.h",
        "source/Irrlicht/*.cpp",
    }

    -- Irrlicht relies on the MSVC-specific _DEBUG macro to detect Debug builds.
    filter "configurations:Debug"
        defines "_DEBUG"

    filter { "system:macosx" }
        cppdialect "gnu++14"
        defines { "GL_SILENCE_DEPRECATION" }
        files {
            "source/Irrlicht/*.mm",
        }
        buildoptions { "-Wno-deprecated-declarations" }

    filter { "system:macosx", "files:source/Irrlicht/Irrlicht.cpp or source/Irrlicht/COSOperator.cpp" }
        compileas "Objective-C++" 
