class Ageticker < Formula
  desc "ASCII age ticker in your terminal"
  homepage "https://github.com/jduraes/AgeTicker"
  version "0.1.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jduraes/AgeTicker/releases/download/v0.1.3/ageticker"
      sha256 "ce26300d92e005e32162e8de08c8f6e611ec79ddac28a4f00bc63fd4b314e07e"
    else
      # Fallback to previous universal build until CI publishes amd64 for 0.1.3
      url "https://github.com/jduraes/AgeTicker/releases/download/v0.1.1/ageticker-macos-universal"
      sha256 "36d819aa2d1113302712244efb5d212922a37b1443033cd1f5bfaf454742dd7e"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "ageticker" => "ageticker"
    else
      bin.install "ageticker-macos-universal" => "ageticker"
    end
  end

  test do
    # Run with no input; expect prompt text in output. Non-interactive test.
    output = shell_output("#{bin}/ageticker --version")
    assert_match "AgeTicker v0.1.3", output
  end
end

