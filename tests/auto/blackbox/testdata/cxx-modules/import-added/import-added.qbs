// user.cppm initially does not import dep, so main.cpp's module map only lists user.
// Adding "import dep" must put dep's module file on that map before main.cpp is recompiled.
// GCC stores that path in the BMI, so a stale map still works there.
CppApplication {
    name: "import-added"
    condition: {
        console.info("toolchainType: " + qbs.toolchainType);
        if (qbs.toolchainType === "msvc"
            || ((qbs.toolchainType === "gcc" || qbs.toolchainType === "mingw")
                && cpp.compilerVersionMajor >= 11)
            || (qbs.toolchainType === "clang" && cpp.compilerVersionMajor >= 16))
            return true;
        console.info("Unsupported toolchainType " + qbs.toolchainType);
        return false;
    }
    consoleApplication: true
    files: [
        "dep.cppm",
        "user.cppm",
        "main.cpp",
    ]
    cpp.cxxLanguageVersion: "c++20"
    cpp.forceUseCxxModules: true
    cpp.treatWarningsAsErrors: true
}
