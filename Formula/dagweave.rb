# Written by scripts/homebrew-formula.sh in dagweave/local on every release, so edit that instead.
class Dagweave < Formula
  desc "Run Argo Workflows locally"
  homepage "https://dagweave.com/local/"
  version "0.1.0-rc.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.10/dagweave-darwin-arm64"
      sha256 "bd356ec0a1fc1a3589d5561efe35fe8c20fe468e342fc3f5f416bb4e2025d306"
    end
    on_intel do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.10/dagweave-darwin-amd64"
      sha256 "ba6170181dad025d41a216fdcefb2706d051cd457725cae224c8370896d4d37a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.10/dagweave-linux-arm64"
      sha256 "162f6f2a15f0c3a2949e9a72d0804fa4cbff444105320f69b9eaab9e91eedfd4"
    end
    on_intel do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.10/dagweave-linux-amd64"
      sha256 "dd4e18981da0ba83daa3eebfe4e50547c63748b3fb94c1cff6fb1b23506ec603"
    end
  end

  def install
    bin.install Dir["dagweave-*"].fetch(0) => "dagweave"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dagweave version")
  end
end
