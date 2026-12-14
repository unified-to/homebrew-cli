# Installs the prebuilt Unified.to CLI from its GitHub release, on macOS and Linux (x86-64 and ARM64).
# To update: change the version in the four URLs and the sha256 values to those in the release's checksums.txt.
class Unified < Formula
  desc "CLI tool for the Unified.to API"
  homepage "https://docs.unified.to/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/unified-to/unified-cli/releases/download/v1.1.0/unified_1.1.0_darwin_arm64.tar.gz"
      sha256 "85a3e978f966aadad8cccb25f202e2c2aa65adec796df1f870dba0d3782eee7f"
    end
    on_intel do
      url "https://github.com/unified-to/unified-cli/releases/download/v1.1.0/unified_1.1.0_darwin_amd64.tar.gz"
      sha256 "2f2969f2da96ec5e87cf9338f1e27107e478bf6f748e25b4e68e824184d8907d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/unified-to/unified-cli/releases/download/v1.1.0/unified_1.1.0_linux_arm64.tar.gz"
      sha256 "79a5337654ac480dff64d522a69baeb751f82c3aa27135124d31fb34d5f58b7d"
    end
    on_intel do
      url "https://github.com/unified-to/unified-cli/releases/download/v1.1.0/unified_1.1.0_linux_amd64.tar.gz"
      sha256 "3cee07dba1170e8094d3dc0203942f3f7335773ec7df8be03f85f3be069455b6"
    end
  end

  def install
    bin.install "unified"
    generate_completions_from_executable(bin/"unified", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unified version")
    assert_match "Unified.to API", shell_output("#{bin}/unified --help")
  end
end
