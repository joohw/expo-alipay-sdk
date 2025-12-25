# expo-alipay.podspec

require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "expo-alipay" 
  s.version      = package["version"]
  s.summary      = package["description"]
  s.description  = <<-DESC
                   为 Expo 和 React Native 提供支付宝支付功能的原生模块。
                   基于最新支付宝 SDK 开发，支持 iOS 和 Android 平台。
                   DESC
  s.homepage     = "https://github.com/your-username/expo-alipay"
  s.license      = "MIT"
  s.authors      = { "Your Name" => "your.email@example.com"}
  s.platforms    = { :ios => "9.0" }
  s.source       = { :git => "https://github.com/your-username/expo-alipay.git", :tag => "#{s.version}" }
  s.source_files = "ios/**/*.{h,c,cc,cpp,m,mm,swift}"
  s.requires_arc = true
  s.dependency "React"
  
  # 支付宝 SDK Framework - 自动引用 ios/iOS_SDK 目录
  s.vendored_frameworks = "ios/iOS_SDK/AlipaySDK.framework"
  s.resources = "ios/iOS_SDK/AlipaySDK.bundle"
  
  # 系统框架依赖
  s.frameworks = "CoreTelephony", "SystemConfiguration", "CoreMotion"
  s.libraries = "c++", "z"
end

