class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "d29cdd7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vd29cdd7/quizalto-darwin-arm64"
      sha256 "4a437faac8cbe3429fb8112f2b225de1169c98922e4eaab674636160e9863951"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vd29cdd7/quizalto-darwin-amd64"
      sha256 "fe289bdf5c65d18f996beeb969c7ea5b7c700c613bbadaa52fb8add681795b0e"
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
