class VipEditor < Formula
  desc "Special TUI Text Editor Factorial Program"
  # Point this to your main/original source code repository
  homepage "https://github.com/live-by-unix/VIP"
  url "https://github.com/live-by-unix/VIP/archive/refs/heads/main.zip"
  
  # EXPLICITLY SET THE VERSION HERE SO HOMEBREW STOPS COMPLAINING
  version "1.0.0"
  
  sha256 :no_check
  license "BSD-3-Clause"

  depends_on "python@3"

  def install
    bin.install "vip.py" => "vip-editor"
  end

  test do
    assert_predicate bin/"vip-editor", :exist?
  end
end
