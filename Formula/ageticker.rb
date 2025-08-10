class Ageticker < Formula
  desc "ASCII age ticker in your terminal"
  homepage "https://github.com/jduraes/AgeTicker"
  version "0.1.1"

  on_macos do
    url "https://github.com/jduraes/AgeTicker/releases/download/v0.1.1/ageticker-macos-universal"
    sha256 "36d819aa2d1113302712244efb5d212922a37b1443033cd1f5bfaf454742dd7e"
  end

  def install
    bin.install "ageticker-macos-universal" => "ageticker"
  end

  test do
    # Run with no input; expect prompt text in output. Non-interactive test.
    output = shell_output("#{bin}/ageticker 2>&1", 1)
    assert_match "Date of birth", output
  end
end

