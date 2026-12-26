# typed: strict
# frozen_string_literal: true

# The pilot's formula, rendered by the socle's tap workflow from this
# template: its version, URL and digest become those of the source archive of
# one tag. It exists so that the socle's Homebrew path -- render, bottle,
# pour, test, publish -- runs on the pilot before it runs on a product.
class MaelysPilot < Formula
  desc "Smallest product the Maelys socle can release, kept to try its writes"
  homepage "https://github.com/maelys-dev/maelys-pilot"
  url "https://github.com/maelys-dev/maelys-pilot/archive/refs/tags/v0.4.22.tar.gz"
  sha256 "502f87335694c31bad820f830b13f874e995da3c00e26465e5ea4210c7dbc865"
  license "MPL-2.0"

  bottle do
    root_url "https://github.com/maelys-dev/maelys-pilot/releases/download/v0.4.22"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "f512d7897e01a4517261cafa10bc1ac801211bcd5f2aee5f0b123f6d43a05f8d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d63252c436c49dca59d547ba0517665a20bc42bd2a73a9a3794281b7fff9266e"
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
