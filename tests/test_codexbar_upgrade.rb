# frozen_string_literal: true

require "cask/cask_loader"

# A Homebrew install disables Sparkle, so even users who skip self-updating
# casks must be offered the available CodexBar upgrade.
ENV["HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS"] = "1"
cask = Cask::CaskLoader.load("steipete/tap/codexbar")
cask.define_singleton_method(:installed_version) { "0.0.0" }
raise "Homebrew skipped an available CodexBar upgrade" unless cask.outdated?

current_version = cask.version.to_s
cask.define_singleton_method(:installed_version) { current_version }
raise "Homebrew marked the current CodexBar as outdated" if cask.outdated?

puts "CodexBar upgrade detection passed"
