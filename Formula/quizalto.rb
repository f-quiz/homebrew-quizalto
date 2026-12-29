class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "ca7e062"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vca7e062/quizalto-darwin-arm64"
      sha256 "55fa9bef0af1ae3338d84074643c2e34fe5e80d685b7f5d080a6dad6705f94d0"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vca7e062/quizalto-darwin-amd64"
      sha256 "9f10e5c2764f116c6992415d5d3d85f6b8876f16f2d27489ca4b2e5adadaa959"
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
