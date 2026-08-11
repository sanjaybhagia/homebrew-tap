class Perspio < Formula
  desc "Command-line interface for the Perspio API"
  homepage "https://github.com/sanjaybhagia/perspio-cli"
  version "0.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.2/perspio_v0.0.2_darwin_arm64.tar.gz"
      sha256 "fab34b0e194dbe29d64be3f9394337c281d49c8bb7cff3f0d516c38b2975841d"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.2/perspio_v0.0.2_darwin_amd64.tar.gz"
      sha256 "9a8b60fb19bd3bd99f30eb6ca833d8bf6517cf54a1af08eee996229be54b2e14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.2/perspio_v0.0.2_linux_arm64.tar.gz"
      sha256 "d4b361c4f0ba49e6bc72d363b3a4384f98737a74d6f6979e3a7dba31aff47ce1"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.2/perspio_v0.0.2_linux_amd64.tar.gz"
      sha256 "299467803d8ac0dcbbcdcedec9e19bc75aa529104fde41646695ea71082c081d"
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
