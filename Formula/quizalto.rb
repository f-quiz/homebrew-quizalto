class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "d5ffc26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/vd5ffc26/quizalto-darwin-arm64"
      sha256 "8d008d6ae824fcb5b6f7cbf2f595425d3ef83632f8b088a2f2c25fbf60fde586"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/vd5ffc26/quizalto-darwin-amd64"
      sha256 "c62260b3e512db036e711ca578190811f3cffa77a0c858f066f097e406d0f7ee"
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
