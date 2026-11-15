
// swift-tools-version: 5.7

import PackageDescription

let package = Package(
   name: "EnrollFramework",

   platforms: [
       .iOS(.v15)
   ],

   products: [
       .library(
           name: "EnrollFramework",
           targets: [
               "EnrollFramework",
               "EnrollSDKSupport"
           ]
       )
   ],

   dependencies: [
       .package(
           url: "https://github.com/innovatrics/dot-ios-sdk-spm.git",
           exact: "9.0.2"
       )
   ],

   targets: [

       .binaryTarget(
           name: "EnrollFramework",
           path: "3.0.27/EnrollFramework.xcframework"
       ),

       .target(
           name: "EnrollSDKSupport",
           dependencies: [
               "EnrollFramework",
               .product(name: "DotFaceDetectionFast", package: "dot-ios-sdk-spm"),
               .product(name: "DotFaceBackgroundUniformity", package: "dot-ios-sdk-spm"),
               .product(name: "DotFaceExpressionNeutral", package: "dot-ios-sdk-spm"),
               .product(name: "DotDocument", package: "dot-ios-sdk-spm"),
               .product(name: "DotNfc", package: "dot-ios-sdk-spm")
           ],
           path: "Sources/EnrollSDKSupport"
       )
   ]
)

