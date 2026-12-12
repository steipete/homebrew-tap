# typed: strict
# frozen_string_literal: true

require "formula"

path = Pathname.new(ARGV.fetch(0, File.expand_path("../Formula/poltergeist.rb", __dir__)))
load path
formula = Poltergeist.new("poltergeist", path, :stable)
requirement = formula.requirements.find { |item| item.is_a?(MacOSRequirement) }
raise "Poltergeist's Mach-O binaries must require macOS" unless requirement&.fatal?

[:arm64, :x86_64].each do |arch|
  linux = Utils::Bottles::Tag.new(system: :linux, arch:)
  macos = Utils::Bottles::Tag.new(system: :sequoia, arch:)
  raise "Poltergeist must reject Linux #{arch}" if requirement.platform_supported?(linux)
  raise "Poltergeist must support macOS #{arch}" unless requirement.platform_supported?(macos)
end

puts "Poltergeist platform requirements passed"
