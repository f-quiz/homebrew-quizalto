class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "3e24e3d"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v3e24e3d/quizalto-darwin-arm64"
      sha256 "4ad53fbc514fe1e918483194bfdf6bd3f6983354b32f052b8881c9ef51a3cc43"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v3e24e3d/quizalto-darwin-amd64"
      sha256 "54455261dd536ca0c031fa63897dbcb22c9e603d43cca9774afa682a476b4a85"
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
