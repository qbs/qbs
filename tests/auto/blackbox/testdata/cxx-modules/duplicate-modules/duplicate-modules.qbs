Project {
    Product {
        name: "cxxModules"
        Depends { name: "cpp" }
        condition: {
            if (qbs.toolchainType === "msvc"
                || ((qbs.toolchainType === "gcc" || qbs.toolchainType === "mingw")
                    && cpp.compilerVersionMajor >= 11)
                || (qbs.toolchainType === "clang" && cpp.compilerVersionMajor >= 16))
                return true;
            console.info("Unsupported toolchainType " + qbs.toolchainType);
            return false;
        }
    }
    StaticLibrary {
        name: "liba"
        condition: cxxModules.present
        Depends { name: "cxxModules"; required: false }
        Depends { name: "cpp" }
        files: ["liba/duplicate.cppm"]
        cpp.cxxLanguageVersion: "c++20"
        cpp.forceUseCxxModules: true
        cpp.treatWarningsAsErrors: true
    }
    StaticLibrary {
        name: "libb"
        condition: cxxModules.present
        Depends { name: "cxxModules"; required: false }
        Depends { name: "cpp" }
        files: ["libb/duplicate.cppm"]
        cpp.cxxLanguageVersion: "c++20"
        cpp.forceUseCxxModules: true
        cpp.treatWarningsAsErrors: true
    }
    CppApplication {
        name: "app-first"
        condition: cxxModules.present
        consoleApplication: true
        Depends { name: "cxxModules"; required: false }
        Depends { name: "liba" }
        Depends { name: "libb" }
        files: ["app/main.cpp"]
        cpp.defines: ["EXPECTED=0"]
        cpp.cxxLanguageVersion: "c++20"
        cpp.forceUseCxxModules: true
        cpp.treatWarningsAsErrors: true
    }
    CppApplication {
        name: "app-second"
        condition: cxxModules.present
        consoleApplication: true
        Depends { name: "cxxModules"; required: false }
        Depends { name: "libb" }
        Depends { name: "liba" }
        files: ["app/main.cpp"]
        cpp.defines: ["EXPECTED=1"]
        cpp.cxxLanguageVersion: "c++20"
        cpp.forceUseCxxModules: true
        cpp.treatWarningsAsErrors: true
    }
}
