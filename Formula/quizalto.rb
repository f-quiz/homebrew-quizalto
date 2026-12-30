class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "cbafc75"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vcbafc75/quizalto-darwin-arm64"
      sha256 "3d6684c6bb984edb958839f5c39b6d0b189900c166671a79c78fac7846d67603"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vcbafc75/quizalto-darwin-amd64"
      sha256 "db16ee90eafa0fd7585a4874ccbbe7e6fee58306f80af1d1567ddfd75f101b4c"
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
