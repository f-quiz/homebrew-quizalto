class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "fef59e9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vfef59e9/quizalto-darwin-arm64"
      sha256 "c93db96e2f11529285b53b4cbc15720ee953a2ee9bb806b9cfaf88990916752b"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vfef59e9/quizalto-darwin-amd64"
      sha256 "bbdd6104e76a947d51595958153c9547b0423356e3ac168b56b13818d1907365"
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
