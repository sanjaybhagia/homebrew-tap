class Perspio < Formula
  desc "Command-line interface for the Perspio API"
  homepage "https://github.com/sanjaybhagia/perspio-cli"
  version "0.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.4/perspio_v0.0.4_darwin_arm64.tar.gz"
      sha256 "30b637f2f01b7daf06d5c1a1a63d358d9b35fc926aafa8db1335b890007332e0"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.4/perspio_v0.0.4_darwin_amd64.tar.gz"
      sha256 "c29e97bf081a756e55757ce49eb80b8df517d34e5e49732e4bb96f92242c3f84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.4/perspio_v0.0.4_linux_arm64.tar.gz"
      sha256 "40728b1554e9ae50342056cd38f0b5f60717c84bc5188433846864dbec72a220"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.4/perspio_v0.0.4_linux_amd64.tar.gz"
      sha256 "d865c083c29b565851e34ae8bb08fdc236cc4c50f16ef1eb6c4be35f9b91e143"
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
