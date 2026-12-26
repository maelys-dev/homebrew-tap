# typed: strict
# frozen_string_literal: true

# The pilot's formula, rendered by the socle's tap workflow from this
# template: its version, URL and digest become those of the source archive of
# one tag. It exists so that the socle's Homebrew path -- render, bottle,
# pour, test, publish -- runs on the pilot before it runs on a product.
class MaelysPilot < Formula
  desc "Smallest product the Maelys socle can release, kept to try its writes"
  homepage "https://github.com/maelys-dev/maelys-pilot"
  url "https://github.com/maelys-dev/maelys-pilot/archive/refs/tags/v0.4.21.tar.gz"
  sha256 "c35a1d332ed10eb88c7088b63fa3ab574c0b2daaee09cbc2dc782cb150a5bfa1"
  license "MPL-2.0"

  bottle do
    root_url "https://github.com/maelys-dev/maelys-pilot/releases/download/v0.4.21"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "9b97c74af4670493810b67a31036ac445a9d57ea09cb7dd03d305e15f725cc00"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c5317d1d7dd91b49f19c3f6d92932b1e8dfbd6337e1b1269e13849c299d9325f"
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
