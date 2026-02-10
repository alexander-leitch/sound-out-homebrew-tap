class SoundOut < Formula
  desc "A macOS tool to change audio output source of applications"
  homepage "https://github.com/your-username/sound-out"
  url "file:///Users/alexanderleitch/Code/2026-02-10-sound-out/sound-out-0.1.0.tar.gz"
  sha256 "adc83c200793b7f60ef9ad83454279ac8af57336436216074f18da647c7b21d6"
  version "0.1.0"
  license "MIT"

  depends_on "rust" => :build
  depends_on "switchaudio-osx"

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    system "#{bin}/sound-out", "--help"
    system "#{bin}/sound-out", "list-devices"
  end
end