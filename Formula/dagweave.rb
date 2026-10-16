# Written by scripts/homebrew-formula.sh in dagweave/local on every release, so edit that instead.
class Dagweave < Formula
  desc "Run Argo Workflows locally"
  homepage "https://dagweave.com/local/"
  version "0.1.0-rc.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.7/dagweave-darwin-arm64"
      sha256 "d5d6140f55b4f0c5671266af50e4df8f49fccbc8fb75d94472577b5adc46268c"
    end
    on_intel do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.7/dagweave-darwin-amd64"
      sha256 "11cac1b7ebf126189084e059eb195391db937bf02f4a5c6176c567b3d0bac54e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.7/dagweave-linux-arm64"
      sha256 "535b6aecef686fc26bdd426a2de0e0a47ca82dc98796834d27c7227c3b9f2f1a"
    end
    on_intel do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.7/dagweave-linux-amd64"
      sha256 "f78822b198b6ffbe0f2fe2ad40e060c8f1885f7be0622d19d1f4d4123fb1c5c7"
    end
  end

  def install
    bin.install Dir["dagweave-*"].fetch(0) => "dagweave"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dagweave version")
  end
end
