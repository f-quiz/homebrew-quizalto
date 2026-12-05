class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "6763854"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v6763854/quizalto-darwin-arm64"
      sha256 "cffe38870b9fccea7cddc601ccd7c8ec06c7805b871d139151943e317a475979"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v6763854/quizalto-darwin-amd64"
      sha256 "23bfb7edb7c74ff926820cdf51ad37bc9f0f7e969d639edaa41228e64f17e125"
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
