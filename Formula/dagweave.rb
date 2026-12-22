# Written by scripts/homebrew-formula.sh in dagweave/local on every release, so edit that instead.
class Dagweave < Formula
  desc "Run Argo Workflows locally"
  homepage "https://dagweave.com/local/"
  version "0.1.0-rc.9"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.9/dagweave-darwin-arm64"
      sha256 "ebc8ebeda5e41b23b145dbd7acec27da1f5c0561e27c2d0b1fdd8451584765c3"
    end
    on_intel do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.9/dagweave-darwin-amd64"
      sha256 "bd1801c16875f8803135ddcab15efc0b16ec2399af1af9c8c25078a8f1a17011"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.9/dagweave-linux-arm64"
      sha256 "494a07d587e6a7bbd7221e1e32783531eb9296715a957044987d56a417b0c35d"
    end
    on_intel do
      url "https://github.com/dagweave/local-releases/releases/download/v0.1.0-rc.9/dagweave-linux-amd64"
      sha256 "59cbb056f97fc83f90eb2a7d3b180bfaf9b42090816a49b5b6b028f0865331f7"
    end
  end

  def install
    bin.install Dir["dagweave-*"].fetch(0) => "dagweave"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dagweave version")
  end
end
