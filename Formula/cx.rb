# typed: strict
# frozen_string_literal: true

# Installs the full CX binary from a platform archive of the private release.
class Cx < Formula
  desc "Persistent terminal activities and local or SSH views"
  homepage "https://github.com/maelys-dev/maelys-activity"

  asset, checksum = if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    [978989101, "342e3c6b9230e6767deaefa780146bfcd56026fce7571d1e17566edf89ffcb94"]
  elsif Homebrew::SimulateSystem.current_arch == :arm
    [978989006, "b4ab978ff75309b9201f744a41aa8ee943ce17963d36b59140b1577219d31241"]
  else
    [978989001, "9335fb62b741435e3a81326f8dc0fa77f8771d2d628b5d5c3b50664dbb114d40"]
  end

  url "https://api.github.com/repos/maelys-dev/maelys-activity/releases/assets/#{asset}",
      headers: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")}",
      ]
  version "0.28.0"
  sha256 checksum
  license "MPL-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
  end

  def install
    bin.install "bin/cx"
  end

  test do
    assert_equal "cx #{version}", shell_output("#{bin}/cx version --lang en").strip
    capabilities = JSON.parse(shell_output("#{bin}/cx capabilities --lang en --format json"))
    assert_includes capabilities.fetch("data").fetch("features"), "activity.create"
  end
end
