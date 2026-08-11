class Perspio < Formula
  desc "Command-line interface for the Perspio API"
  homepage "https://github.com/sanjaybhagia/perspio-cli"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.1/perspio_v0.0.1_darwin_arm64.tar.gz"
      sha256 "04b7a108ade2d196a2b74669b796334bb253496f4bd2a556e548d08207bb5b32"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.1/perspio_v0.0.1_darwin_amd64.tar.gz"
      sha256 "6d1301335ede27e7df5dc2dc78bbcbeaf5f96b34ba6cc6d46712e546465bbfcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.1/perspio_v0.0.1_linux_arm64.tar.gz"
      sha256 "25d74400d5bad55670e51b0b6b41bdae249376b9554a7f6ff24aa32261b12bef"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.1/perspio_v0.0.1_linux_amd64.tar.gz"
      sha256 "b11f4e1fcce505ee01b38a3d5da361068458eadea65362c73dc4e9b1475855d3"
    end
  end

  def install
    bin.install "perspio"
    generate_completions_from_executable(bin/"perspio", "completion")
  end

  test do
    assert_match "Perspio CLI", shell_output("#{bin}/perspio --version")
  end
end
