class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.19.0"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.19.0/craft-darwin-arm64.gz"
      sha256 "579b1ac35eeaceca3c96453c7a55f56cc255c0bfb6a609b0c281b2d5211776ce"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.19.0/craft-linux-arm64.gz"
      sha256 "27260b22096447009f594ec9089000007a86013f9c1c313b428f74ec305d7039"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.19.0/craft-linux-x64.gz"
      sha256 "8bfff95b96dd793cfcd8b6c5c63c84967fb50595b909d45febedf1e352635122"
    else
      raise "Unsupported Linux CPU architecture"
    end
  else
    raise "Unsupported operating system"
  end

  def install
    bin.install Dir["craft-*"].first => "craft"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/craft --version").chomp
  end
end
