Pod::Spec.new do |s|
  s.name             = 'fiber_app'
  s.version          = '5.1.0'
  s.summary          = 'The haptics and the sounds of the widgets of fiber_app on iOS.'
  s.description      = <<-DESC
Plays the haptics of each kind the widgets of fiber_app name, and the sound
files of the assets of the app, through a Pigeon bridge.
                       DESC
  s.homepage         = 'https://github.com/d-fiber/fiber_app'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Fiber' => 'https://github.com/d-fiber' }
  s.source           = { :path => '.' }
  s.source_files     = 'fiber_app/Sources/fiber_app/**/*.swift'
  s.dependency 'Flutter'
  s.ios.deployment_target = '13.0'
  s.ios.frameworks = 'UIKit', 'AVFoundation', 'AudioToolbox', 'CoreHaptics'

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
