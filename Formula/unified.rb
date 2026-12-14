# Builds the Unified.to CLI from source, so it installs on macOS (Intel and Apple silicon) and Linux.
# unified-to/unified-cli has no GitHub release yet, so this pins a commit (the revision is the checksum).
# Once GoReleaser publishes releases (its `brews:` section writes this file), it replaces this formula
# with one that installs prebuilt binaries.
class Unified < Formula
  desc "CLI tool for the Unified.to API"
  homepage "https://docs.unified.to/cli"
  url "https://github.com/unified-to/unified-cli.git",
      revision: "02a88de3c73bb92bd67ae0467d226cfe34ae8876"
  version "1.1.0"
  license "MIT"
  head "https://github.com/unified-to/unified-cli.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-X github.com/unified-to/unified-cli/cmd.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"unified")
    generate_completions_from_executable(bin/"unified", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unified version")
    assert_match "Unified.to API", shell_output("#{bin}/unified --help")
  end
end
