class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "61d7fbe"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v61d7fbe/quizalto-darwin-arm64"
      sha256 "e6c1113529988b5e3a23196bb1108035d1aa1aec3eecd63a011a1f986758c8df"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v61d7fbe/quizalto-darwin-amd64"
      sha256 "ce2ccd0300e51f01a09035798b2f4555d86cf336d2731925592df400be957753"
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
