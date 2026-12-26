# typed: strict
# frozen_string_literal: true

# The pilot's formula, rendered by the socle's tap workflow from this
# template: its version, URL and digest become those of the source archive of
# one tag. It exists so that the socle's Homebrew path -- render, bottle,
# pour, test, publish -- runs on the pilot before it runs on a product.
class MaelysPilot < Formula
  desc "Smallest product the Maelys socle can release, kept to try its writes"
  homepage "https://github.com/maelys-dev/maelys-pilot"
  url "https://github.com/maelys-dev/maelys-pilot/archive/refs/tags/v0.4.20.tar.gz"
  sha256 "063c5a0d6dcd4bd79a39c3b9f964047cf7aba048529f414d87d8e018f69a891d"
  license "MPL-2.0"

  bottle do
    root_url "https://github.com/maelys-dev/maelys-pilot/releases/download/v0.4.20"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "23d4418cf15ef8411565ebb89c601597f36deb24b94aa337e33590afb872d031"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "04d5c793865afb460ce76ad9bfcb4e716457678b3d350f8fb6daa2ea044e6b02"
  end

  def install
    system "make", "CC=#{ENV.cc}"
    bin.install "build/maelys-pilot"
  end

  # Run on the bottle a user pours, by the socle's tap workflow: what is
  # asserted is what an installed copy answers, not what the build left.
  test do
    assert_equal "maelys-pilot #{version}", shell_output("#{bin}/maelys-pilot --version").strip
    assert_equal "hello, brew", shell_output("#{bin}/maelys-pilot greet brew").strip
    shell_output("#{bin}/maelys-pilot greet", 2)
  end
end
