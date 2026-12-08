# Written by ci-cd-release-infrastructure (update-homebrew-binary.yml).
# Do not edit release URLs or checksums by hand.
class Focal < Formula
  desc "Extract token-efficient codebase context, diffs, and CI logs for LLMs"
  homepage "https://github.com/JacksonFergusonDev/focal"
  version "0.6.0"
  license "MIT"

  head do
    url "https://github.com/JacksonFergusonDev/focal.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/JacksonFergusonDev/focal/releases/download/v0.6.0/focal-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "83020ee6e3e2d0c298600d71cdbaf692ac2cdee8047014c7d9024695e4cefe46"
    end
    on_intel do
      url "https://github.com/JacksonFergusonDev/focal/releases/download/v0.6.0/focal-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "fe5eeeb5a7475c7a9557bd29d32fd1d166eae8bb525a8aca6da5666cc75ee499"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JacksonFergusonDev/focal/releases/download/v0.6.0/focal-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b308256d52869610e626f8b0d30f3d918a06765caeae7a58f14769352e4511a"
    end
    on_intel do
      url "https://github.com/JacksonFergusonDev/focal/releases/download/v0.6.0/focal-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62e3105eddc5e73f5b09cee449811d0cc1e04be09aaefe9a9f2088d93dac35f5"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "focal"
    end
  end

  test do
    assert_match(/^focal version \d+\.\d+\.\d+/, shell_output("#{bin}/focal --version"))
  end
end
