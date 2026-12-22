class Ofsht < Formula
  desc "Command-line tool for managing Git worktrees with automation features"
  homepage "https://github.com/wadackel/ofsht"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/wadackel/ofsht/releases/download/v0.8.2/ofsht-aarch64-apple-darwin.tar.gz"
      sha256 "237452341690f25780850c834f8842dc19dc1209339fdb88db0e76ab0f7ecd68"
    end

    on_intel do
      url "https://github.com/wadackel/ofsht/releases/download/v0.8.2/ofsht-x86_64-apple-darwin.tar.gz"
      sha256 "fe3d2257d4b9c70dc37e70ce3cc16d09a77d33202af5f369e084917236fd2ddb"
    end
  end

  def install
    bin.install "ofsht"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ofsht --version")
  end
end
