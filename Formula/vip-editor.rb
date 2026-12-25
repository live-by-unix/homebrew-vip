class VipEditor < Formula
  desc "Special TUI Text Editor Factorial Program"
  homepage "https://github.com/live-by-unix/VIP"
  url "https://github.com/live-by-unix/VIP/archive/refs/heads/main.zip"
  
  # EXPLICITLY SET THE VERSION HERE SO HOMEBREW STOPS COMPLAINING
  version "3.0.0"
  
  sha256 " f544347997952bdc660a88249bfdd94f1e5c6c2e103860a8fdcd517db6607f81"
  license "BSD-3-Clause"

  depends_on "python@3"

  def install
    bin.install "vip.py" => "vip-editor"
  end

  test do
    assert_predicate bin/"vip-editor", :exist?
  end
end
