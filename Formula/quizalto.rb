class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "22a0ae1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v22a0ae1/quizalto-darwin-arm64"
      sha256 "702bb378f0cd7290e24fc95c7502d8a7725d76bf172623b36d2ecb08f91a7e80"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v22a0ae1/quizalto-darwin-amd64"
      sha256 "d2a7a0e617d9eb05b69cf7c33504b0720f80d4bac31da8aa6f61b6aabb3f9f34"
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
