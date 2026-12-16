# Written by scripts/homebrew-formula.sh in dagweave/local on every release, so edit that instead.
class Dagweave < Formula
  desc "Run Argo Workflows locally"
  homepage "https://dagweave.com/local/"
  version "0.1.0-rc.8"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.8/dagweave-darwin-arm64"
      sha256 "d7fb0ab99e6f85edf4c0b9ddea35603daf66db162891bd24fc9d19a2c0d9edf4"
    end
    on_intel do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.8/dagweave-darwin-amd64"
      sha256 "7570f88b4ef527bd179789e9894ea5ee9e0e1a86c21b4364c83a950286a091dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.8/dagweave-linux-arm64"
      sha256 "7a883c78bf743851d15f6e5aeab9aaa3c086de71c4574aaf3f3978ebb6311ef7"
    end
    on_intel do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.8/dagweave-linux-amd64"
      sha256 "336d2e3da953adefad73e56d5c687ba22a5ec65ec4067d2b8f7d8c7b76d1b1c1"
    end
  end

  def install
    bin.install Dir["dagweave-*"].fetch(0) => "dagweave"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dagweave version")
  end
end
