class Perspio < Formula
  desc "Command-line interface for the Perspio API"
  homepage "https://github.com/sanjaybhagia/perspio-cli"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.1/perspio_v0.0.1_darwin_arm64.tar.gz"
      sha256 "e273bb3c7fd7ed10a4d4fc6691d8ef21a17117f63b07bb27dc411b068c60f2c9"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.1/perspio_v0.0.1_darwin_amd64.tar.gz"
      sha256 "837dc61ea61160909d9e272f6415748d3f05d3ccaf609eb3731ebfb152af17e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.1/perspio_v0.0.1_linux_arm64.tar.gz"
      sha256 "f2de1929ca2e642afbc3720ea2a38c245d27491365ec00c08ce5e07897ae9971"
    end
    on_intel do
      url "https://github.com/sanjaybhagia/perspio-cli/releases/download/v0.0.1/perspio_v0.0.1_linux_amd64.tar.gz"
      sha256 "e82ec5d4d64afe6fd88d9dced73cd79f597722f13eaa82a5fd8cb7facda047d4"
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
