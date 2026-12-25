class VipEditor < Formula
  desc "Special TUI Text Editor Factorial Program"
  homepage "https://github.com/live-by-unix/VIP"
  url "https://github.com/live-by-unix/VIP/archive/refs/heads/main.zip"
  
  # EXPLICITLY SET THE VERSION HERE SO HOMEBREW STOPS COMPLAINING
  version "3.0.0"
  
  sha256 "6c9e444c359953397b495a47117f114d1a7cabc2334d5613f1cf30ffe74110e2"
  license "BSD-3-Clause"

  depends_on "python@3"

  def install
    bin.install "vip.py" => "vip-editor"
  end

  test do
    assert_predicate bin/"vip-editor", :exist?
  end
end
