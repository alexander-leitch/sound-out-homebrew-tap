class SoundOut < Formula
  desc "A macOS tool to change audio output source of applications"
  homepage "https://github.com/your-username/sound-out"
  url "file:///Users/alexanderleitch/Code/2026-02-10-sound-out"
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