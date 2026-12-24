# SPDX-FileCopyrightText: 2026 Alexei Lemos Cavalcante Ferreira <hi@lx8labs.com>
# SPDX-License-Identifier: GPL-3.0-or-later
# Official Homebrew formula for Lx8 Labs — Aimem Open Local AI Memory Standard.
# Install:
#   brew tap LX8/tap
#   brew install aimem-open-spec

class AimemOpenSpec < Formula
  desc "Open local AI memory standard, Popperian falsifier gate & FP32/Q8/Q4 codec"
  homepage "https://lx8labs.com/aimem/"
  url "https://github.com/LX8/aimem-open-spec/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "80d03a37b209614746ad0382c3606ef78ed318777ebe3b1a6b0279a078b78698"
  license "GPL-3.0-or-later"
  head "https://github.com/LX8/aimem-open-spec.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Verify the fail-closed Popperian falsifier & statutory DLP gate offline:
        aimem-open-spec verify-gate
        aimem-open-spec bench

      Overview & specification:
        https://lx8labs.com/aimem/
        https://github.com/LX8/aimem-open-spec
    EOS
  end

  test do
    output = shell_output("#{bin}/aimem-open-spec verify-gate")
    assert_match "PASS", output
  end
end
