class Perspio < Formula
  desc "Command-line interface for the Perspio API"
  homepage "https://github.com/sanjaybhagia/perspio-cli"
  version "0.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.3/perspio_v0.0.3_darwin_arm64.tar.gz"
      sha256 "1a193f033404ad5c2fd772d41a2db57d0ec7a04309cf83153a14e9605128ac89"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.3/perspio_v0.0.3_darwin_amd64.tar.gz"
      sha256 "099a6547f1a890c35118b81f18615cb1cc8fc2ee6ea4825b81e7cf1205e4dd4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.3/perspio_v0.0.3_linux_arm64.tar.gz"
      sha256 "1f78b620610c30231e1d21dda3179741af7b88001f3f64925ea5c89cd1a13f10"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.3/perspio_v0.0.3_linux_amd64.tar.gz"
      sha256 "d013d3b9ab1b9ce5f66b7f91f3e1600592dce2a4a0fc87e75f422acba9781673"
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
