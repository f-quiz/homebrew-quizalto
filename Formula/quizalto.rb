class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "d5ffc26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/vd5ffc26/quizalto-darwin-arm64"
      sha256 "5ee59dbadb9e66bea345acf723e7f3d5b350463f2b5d7d7362f2a56c8c13e243"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/vd5ffc26/quizalto-darwin-amd64"
      sha256 "1da6605cbae1b5ed524f289bc7c50eb6ebe830f62f02a02031fda9ef83d59713"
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
