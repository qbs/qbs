import qbs.FileInfo
import qbs.Host
import qbs.Probes

Product {
    Depends { name: "cpp" }

    Probes.BinaryProbe {
        id: msbuildProbe
        names: ["MSBuild"]
        searchPaths: {
            var paths = [];
            var dir = cpp.toolchainInstallPath;
            while (dir && dir !== FileInfo.path(dir)) {
                paths.push(dir);
                dir = FileInfo.path(dir);
            }
            return paths;
        }
        pathSuffixes: ["MSBuild/Current/Bin", "MSBuild/15.0/Bin"]
    }

    property bool dummy: {
        var platforms = {
            "x86": "Win32",
            "x86_64": "x64",
            "arm64": "ARM64"
        };
        var data = {
            architecture: qbs.architecture,
            platform: platforms[qbs.architecture] || "",
            msbuildPath: msbuildProbe.found ? msbuildProbe.filePath : "",
            crossCompiling: qbs.targetPlatform !== qbs.hostPlatform
                    || qbs.architecture !== Host.architecture()
        };
        console.info("---" + JSON.stringify(data) + "---");
    }
}
