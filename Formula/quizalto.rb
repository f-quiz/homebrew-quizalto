class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "3627408"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v3627408/quizalto-darwin-arm64"
      sha256 "48f28c2b698fc95665c9d1d5d136da11f883b0d3061b1cea7b1cf22b825d8169"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v3627408/quizalto-darwin-amd64"
      sha256 "20e164ebe0d0c72ff489261c0722fe31046355db2084b0948e60a7898b311b48"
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
