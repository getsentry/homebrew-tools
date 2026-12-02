class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.15.0"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.15.0/craft-darwin-arm64.gz"
      sha256 "dfbac322cc2e4c8fb294867ea70c66031c51b60f8396d2aa0f9653877cf8aee4"
    elsif Hardware::CPU.intel?
      url "https://github.com/getsentry/craft/releases/download/3.15.0/craft-darwin-x64.gz"
      sha256 "694c40e5cdb0b8af84e5497ff4a3acbf5a22c26aed0559096e1d294e9bdc7f23"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.15.0/craft-linux-arm64.gz"
      sha256 "8f091ef8e81cf1176738efafd19a01814ec7d083bca472a82658d6bcaf41e285"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.15.0/craft-linux-x64.gz"
      sha256 "b100bfbee0aeaf80cecfec4177c09e2264030a75b15265947f82ff64cd5e0181"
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
