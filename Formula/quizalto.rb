class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "e3ddf31"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/ve3ddf31/quizalto-darwin-arm64"
      sha256 "7cc99893e88ec60b1b06ce511a8269066fd74fc89ffccb7bc302d4b63d77f8c6"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/ve3ddf31/quizalto-darwin-amd64"
      sha256 "84f349ce386ca2363d0dbb0f64aee6eea10a5a133453945eb9138fa6d4392e8a"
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
