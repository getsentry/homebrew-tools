class SentryCliAT3 < Formula
  desc "Sentry command-line client for some generic tasks"
  homepage "https://github.com/getsentry/sentry-cli"
  version "3.8.4"
  license "FSL-1.1-MIT"
  if OS.mac?
    url "https://downloads.sentry-cdn.com/sentry-cli/3.8.4/sentry-cli-Darwin-universal"
    sha256 "b13d1efc827ba06b202e539c44e3ba3633b9b3f028e415de3392f320225ed91b"
  elsif OS.linux?
    if Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://downloads.sentry-cdn.com/sentry-cli/3.8.4/sentry-cli-Linux-aarch64"
        sha256 "9a0f5ac9a5366e7d96ba96c5bcc9af77d5680f54ebda6cf97cf130947de4e10b"
      else
        url "https://downloads.sentry-cdn.com/sentry-cli/3.8.4/sentry-cli-Linux-armv7"
        sha256 "c73bb2c9207d38d1681491574369671ff675eed74192a76408a49d2f382338c0"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://downloads.sentry-cdn.com/sentry-cli/3.8.4/sentry-cli-Linux-x86_64"
        sha256 "a5adb21837465fad4ac0b12648d2f8b82456cd55f2a80c293f6a342ee8b51374"
      else
        url "https://downloads.sentry-cdn.com/sentry-cli/3.8.4/sentry-cli-Linux-i686"
        sha256 "e33b581bf2d008fa55fb8f771ba9810365dd67d498979a96f29fce3eada7c59f"
      end
    else
      raise "Unsupported architecture"
    end
  else
      raise "Unsupported operating system"
  end
  # The v4 `sentry` formula links a `sentry-cli` that says the command
  # is now `sentry`. Replace that link, so v3 installed after it works.
  link_overwrite "bin/sentry-cli"
  def install
    bin.install Dir["sentry-cli-*"].first => "sentry-cli"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/sentry-cli --version").chomp
  end
end
