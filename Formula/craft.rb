class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.16.0"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.16.0/craft-darwin-arm64.gz"
      sha256 "e6e6f5b5781c909e4012e46d3e42d5c6766feb20dfb4510bf656148c3c081087"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.16.0/craft-linux-arm64.gz"
      sha256 "442b9c9fab89c91cd563b2dc2eb81eb23db4d01a3b1368a12dac912b24096818"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.16.0/craft-linux-x64.gz"
      sha256 "0f2dc4a327a4f9273f7b8b046a9c5c3a8b2bae100f664f633031b7e8dcfba872"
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
