class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.20.0"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.20.0/craft-darwin-arm64.gz"
      sha256 "0ef6454313c384b7ee33242a76caf7daf215128c049d0751b38f76d3987ed6d7"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.20.0/craft-linux-arm64.gz"
      sha256 "f75089f5d5df254e1b11c01da02dd7c16d9b29d2c42ac41c4733bce2ba0a9876"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.20.0/craft-linux-x64.gz"
      sha256 "e63c7396e1a4ce8b9477c0dd999365ea954a73e9e64e4286ebf4b25856a46e18"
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
