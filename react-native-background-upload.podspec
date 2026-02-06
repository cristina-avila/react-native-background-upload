require "json"

 json = File.read(File.join(__dir__, "package.json"))
 package = JSON.parse(json).deep_symbolize_keys

 Pod::Spec.new do |s|
   s.name = package[:name]
   s.version = "6.6.1"
   s.license = { type: "MIT" }
   s.homepage = "https://github.com/Vydia/react-native-background-upload"
   s.authors = package[:author]
   s.summary = package[:description]
   s.source = { git: package[:repository][:url] }
   s.source_files = "ios/*.{h,m}"
   s.platform = :ios, "15.5"

   s.dependency "React-Core"
   s.frameworks = "UniformTypeIdentifiers"
 end
