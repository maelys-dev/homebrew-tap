# typed: strict
# frozen_string_literal: true

# Installs the full CX binary from a platform archive of the private release.
class Cx < Formula
  desc "Persistent terminal activities and local or SSH views"
  homepage "https://github.com/maelys-dev/maelys-activity"

  asset, checksum = if Homebrew::SimulateSystem.simulating_or_running_on_macos?
    [937894968, "5d54ed0b099ddbd741e7b35f3392371ef057939974cfcca2b18377400c6818df"]
  elsif Homebrew::SimulateSystem.current_arch == :arm
    [937894942, "48810f3b09881bf692c75dfd436c13b5fd722ae0a124a9de88516ff89092c5ed"]
  else
    [937894944, "5b2e1e0d087b962ae910756c02853a70e9d21f95d0c4198d554025087cb8cbf3"]
  end

  url "https://api.github.com/repos/maelys-dev/maelys-activity/releases/assets/#{asset}",
      headers: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")}",
      ]
  version "0.26.1"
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
