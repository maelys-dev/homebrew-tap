# typed: strict
# frozen_string_literal: true

# The pilot's formula, rendered by the socle's tap workflow from this
# template: its version, URL and digest become those of the source archive of
# one tag. It exists so that the socle's Homebrew path -- render, bottle,
# pour, test, publish -- runs on the pilot before it runs on a product.
class MaelysPilot < Formula
  desc "Smallest product the Maelys socle can release, kept to try its writes"
  homepage "https://github.com/maelys-dev/maelys-pilot"
  url "https://github.com/maelys-dev/maelys-pilot/archive/refs/tags/v0.4.19.tar.gz"
  sha256 "f3fab5cd1bf9c78cce4a52ea395ce6eb8b088cfa88627bc7d25159e653aa1dc5"
  license "MPL-2.0"

  bottle do
    root_url "https://github.com/maelys-dev/maelys-pilot/releases/download/v0.4.19"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "1617693858d24c700acff58093f218fea3354d5fb7a6f5355c419cc214274df0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1307ae440c1363d351df2c027121fff84ff3866cfe62b68b6bbf60ffd256f524"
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
