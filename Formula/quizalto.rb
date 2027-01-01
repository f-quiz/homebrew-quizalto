class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "2081d12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v2081d12/quizalto-darwin-arm64"
      sha256 "3f7e764112cdaabed191fb8525d73e47398e7604389f7d09544de3404164fcf9"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v2081d12/quizalto-darwin-amd64"
      sha256 "6019e7442e51058717ece20a24dee4d3720ac76cec1f0b30cc403c7d267ebfc6"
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
