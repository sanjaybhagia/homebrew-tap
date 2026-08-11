class Perspio < Formula
  desc "Command-line interface for the Perspio API"
  homepage "https://github.com/sanjaybhagia/perspio-cli"
  version "0.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.2/perspio_v0.0.2_darwin_arm64.tar.gz"
      sha256 "4e9865b23f8e823f66a932806d33ac792c9d093576738a43a63f32e78a67aaf3"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.2/perspio_v0.0.2_darwin_amd64.tar.gz"
      sha256 "aa98a9ba527d62b62fa92a9b6055e7c40d72c85215768deb511d87d9e30fca5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.2/perspio_v0.0.2_linux_arm64.tar.gz"
      sha256 "f785eec5e06b8a9d4c2beda47ac747116b9e620924847c2073c1f0316c2d9b6f"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.2/perspio_v0.0.2_linux_amd64.tar.gz"
      sha256 "29270248651d6c14d981c2222ac3c61f30e01a70d183f3da8360c8f8f25e210f"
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
