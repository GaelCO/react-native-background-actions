require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

if ENV['RCT_NEW_ARCH_ENABLED'] == '0'
  raise "[react-native-background-actions] react-native-background-actions 5.x requires the New Architecture. Use 4.x with the legacy architecture."
end

Pod::Spec.new do |s|
  s.name         = package['name']
  s.version      = package['version']
  s.summary      = package['description']
  s.homepage     = package['repository']['url']
  s.license      = package['license']
  s.authors      = package['author']
  s.platforms    = { :ios => "15.1", :tvos => "15.1" }
  s.source       = { :git => s.homepage, :tag => "v#{s.version}" }

  s.source_files = "ios/*.{h,m,mm,swift}"
  s.requires_arc = true

  install_modules_dependencies(s)
end
