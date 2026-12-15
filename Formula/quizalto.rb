class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "247905b"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v247905b/quizalto-darwin-arm64"
      sha256 "acaafa79dca785892686a6fefe38d0a6dcac8dd9249e31adaddbb017a99f3dd3"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v247905b/quizalto-darwin-amd64"
      sha256 "31ab59d37a56916a3588e154ac490166bb857758e5fc119fb1bdec89b7997935"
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
