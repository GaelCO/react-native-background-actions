// Swift Package Manager public headers shim (see ios/Package.swift).
// SwiftPM needs `publicHeadersPath` to be a directory that does not also hold
// the package's sources. Mirrors the layout `npx react-native spm scaffold`
// generates for libraries whose headers live at the package root.
// CocoaPods ignores this file (podspec `source_files` is not recursive).
// The module header pulls in the codegen spec, which only compiles as
// Objective-C++: keep it out of plain C/Objective-C (and Swift module map) builds.
#ifdef __cplusplus
#import "../../RNBackgroundActions.h"
#endif
