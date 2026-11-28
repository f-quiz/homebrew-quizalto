class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "372982f"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v372982f/quizalto-darwin-arm64"
      sha256 "d269324be38c1165dd6c0c929408cc40024ffb37d5114de5c22eab71e715a10b"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v372982f/quizalto-darwin-amd64"
      sha256 "5fd941f9d8b11747dfd30b32f691e04fb86bda712da60e32db2cdefb31af9056"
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
