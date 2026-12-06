-- StrippingArmor (SFSE plugin) build definition
-- Based on libxse/commonlibsf-template. Targets Starfield 1.16.244 (SFSE::RUNTIME_LATEST).
set_xmakever("3.0.0")

-- include subprojects
includes("lib/commonlibsf")

-- set project constants
set_project("StrippingArmor")
set_version("1.0.0")
set_license("GPL-3.0")
set_languages("c++23")
set_encodings("utf-8")

-- add common rules
add_rules("mode.debug", "mode.releasedbg")
add_rules("plugin.vsxmake.autoupdate")

-- add packages
add_requires("toml++")

-- define targets
target("StrippingArmor")
    add_rules("commonlibsf.plugin", {
        name = "StrippingArmor",
        author = "cotyounoyume",
        description = "SFSE plugin for Stripping Armor"
    })

    add_packages("toml++")
    add_syslinks("xinput")

    -- add src files
    add_files("Plugin/src/**.cpp")
    add_headerfiles("Plugin/src/**.h")
    add_includedirs("Plugin/src")
    set_pcxxheader("Plugin/src/PCH.h")
