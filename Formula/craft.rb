class Craft < Formula
  desc "Universal release tool"
  homepage "https://craft.sentry.dev"
  version "3.17.0"
  license "MIT"
  depends_on "git"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/craft/releases/download/3.17.0/craft-darwin-arm64.gz"
      sha256 "9e18a0360b5830b92f935395fb4aacfac581c9a6cc0cebc22dec84e8cef9ad34"
    else
      raise "Unsupported macOS CPU architecture"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.17.0/craft-linux-arm64.gz"
      sha256 "0f1afea551f09feec3165e2b7c2947282d8c3b9d33616eb5d2ab087b31772c41"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/craft/releases/download/3.17.0/craft-linux-x64.gz"
      sha256 "cd3b555be3dd33381c85ff87547d023fd9d86730794d29483b3717e35336660e"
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
