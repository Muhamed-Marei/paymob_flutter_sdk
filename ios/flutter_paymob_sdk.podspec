Pod::Spec.new do |s|
  s.name             = 'flutter_paymob_sdk'
  s.version          = '1.0.0'
  s.summary          = 'A Flutter plugin for integrating Paymob payment gateway.'
  s.description      = <<-DESC
A Flutter plugin for integrating Paymob payment gateway with native Android and iOS SDKs support.
                       DESC
  s.homepage         = 'https://github.com/PaymobAccept/flutter_sdk'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Paymob' => 'support@paymob.com' }
  s.source           = { :path => '.' }
  s.source_files = 'flutter_paymob_sdk/Sources/flutter_paymob_sdk/**/*.swift'
  s.resource_bundles = { 'flutter_paymob_sdk_privacy' => ['flutter_paymob_sdk/Sources/flutter_paymob_sdk/PrivacyInfo.xcprivacy'] }

  s.vendored_frameworks = 'flutter_paymob_sdk/Frameworks/PaymobSDK.xcframework'

  s.dependency 'Flutter'

  s.platform = :ios, '13.0'

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
    'FRAMEWORK_SEARCH_PATHS' => '$(PODS_XCFRAMEWORKS_BUILD_DIR)/flutter_paymob_sdk'
  }
  s.swift_version = '5.0'
end
