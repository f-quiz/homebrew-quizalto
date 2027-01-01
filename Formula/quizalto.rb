class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "0d52d5d"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v0d52d5d/quizalto-darwin-arm64"
      sha256 "117561f56d355c760cb6bbd95fcde835696223a2561789b49c5e94c3916393d3"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v0d52d5d/quizalto-darwin-amd64"
      sha256 "d8a20cae10a48eace3c0a439873cc7a856a581deaf28e198b15b6d874505de52"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "quizalto-darwin-arm64" => "quizalto"
    else
      bin.install "quizalto-darwin-amd64" => "quizalto"
    end
  end

  test do
    system bin/"quizalto", "--help"
  end
end
