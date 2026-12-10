class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7bc19c6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v7bc19c6/quizalto-darwin-arm64"
      sha256 "214523c494998c22d3838522b687edcb40d0ecf8ef12706f0e3cd94cb4cc4da8"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v7bc19c6/quizalto-darwin-amd64"
      sha256 "a655169fb2faefaebd4d2080f0d3f5728d84feb88008591636eb197bbdea742c"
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
