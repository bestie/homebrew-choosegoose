class Choosegoose < Formula
  desc "Silly, script-friendly graphical menu program"

  homepage "https://github.com/bestie/choosegoose"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bestie/ChooseGoose/releases/download/v1.1.0/Darwin-arm64.tar.gz"
      sha256 "080ca7bb79ba2287668e7f15f12e991574ea4c4f6ab8960e446d2afd5dd5e81a"

      def install
        bin.install "Darwin-arm64/bin/choosegoose"
      end
    end
  end

  test do
    assert_match "ChooseGoose", shell_output("#{bin}/choosegoose --help", 1)
  end
end
