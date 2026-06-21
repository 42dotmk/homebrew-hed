# Homebrew formula for hed — https://github.com/42dotmk/hed
#
# Ships the prebuilt release binary. Only linux/x86_64 is published today;
# macOS / arm64 users should build from source (see the project README).
# When new tags ship, bump `version` and refresh both sha256 values:
#   sha256sum hed-linux-x86_64 tsi-linux-x86_64
class Hed < Formula
  desc "Small, plugin-based terminal editor written in C"
  homepage "https://github.com/42dotmk/hed"
  version "1.18.1"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/42dotmk/hed/releases/download/v1.18.1/hed-linux-x86_64"
      sha256 "892431e340f97a8f460c0858305e2f6920c1857a998e4c6752ebaf221413d9d6"

      resource "tsi" do
        url "https://github.com/42dotmk/hed/releases/download/v1.18.1/tsi-linux-x86_64"
        sha256 "352b96f04a901d34c8b21a4cb224a1be022647585eef6a4dceaf52efd91d4ce1"
      end
    end
  end

  def install
    unless OS.linux? && Hardware::CPU.intel?
      odie "This tap ships a linux/x86_64 binary only — build from source per the README."
    end
    bin.install "hed-linux-x86_64" => "hed"
    resource("tsi").stage { bin.install "tsi-linux-x86_64" => "tsi" }
  end

  test do
    assert_predicate bin/"hed", :exist?
    assert_predicate bin/"tsi", :exist?
  end
end
