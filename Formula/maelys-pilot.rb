# typed: strict
# frozen_string_literal: true

# The pilot's formula, rendered by the socle's tap workflow from this
# template: its version, URL and digest become those of the source archive of
# one tag. It exists so that the socle's Homebrew path -- render, bottle,
# pour, test, publish -- runs on the pilot before it runs on a product.
class MaelysPilot < Formula
  desc "Smallest product the Maelys socle can release, kept to try its writes"
  homepage "https://github.com/maelys-dev/maelys-pilot"
  url "https://github.com/maelys-dev/maelys-pilot/archive/refs/tags/v0.4.23.tar.gz"
  sha256 "103bc469e51f4a7ac84f6840dcbbd391ff7accb1dda9465bf90b905692c6b325"
  license "MPL-2.0"

  bottle do
    root_url "https://github.com/maelys-dev/maelys-pilot/releases/download/v0.4.23"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "dd471a28533e6a9089730208141c493abf69cf284aa8998214fca2813da64ca9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9c45310fdb61298c776eff9e95f0ae8ef7e1d1097628e9ac3fbac9a7952d49a4"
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
