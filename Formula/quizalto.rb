class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7df9e27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v7df9e27/quizalto-darwin-arm64"
      sha256 "ccd08bbd0ad8f21b33d626cf829586d0d1d3ec9d0cf714446b676af42eff63b4"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v7df9e27/quizalto-darwin-amd64"
      sha256 "cba85e36e12539226d13a6a4f79b8c28e62a79baed0b583e7c548ec78b92269c"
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
