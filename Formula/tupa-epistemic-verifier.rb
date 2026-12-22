# SPDX-FileCopyrightText: 2026 Alexei Lemos Cavalcante Ferreira <ferreira.alexei@gmail.com>
# SPDX-License-Identifier: GPL-3.0-or-later
# Official Homebrew formula for Lx8 Labs — Tupã Epistemic Verifier (zero-dependency Rust/WASM).
# Install:
#   brew tap LX8/tap
#   brew install tupa-epistemic-verifier

class TupaEpistemicVerifier < Formula
  desc "Zero-dependency Rust/WASM verifier (tev): 30 engines, 533/533 mutants, 300 Lean 4"
  homepage "https://github.com/LX8/tupa-epistemic-verifier"
  url "https://github.com/LX8/tupa-epistemic-verifier/archive/refs/tags/v0.21.1.tar.gz"
  sha256 "35ebf217c507d1d52e2e3bbddfa95154acd7f1eb9d1236ff6c9eb0756e7da62c"
  license "GPL-3.0-or-later"
  head "https://github.com/LX8/tupa-epistemic-verifier.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "tupa-epistemic-verifier 0.21.1", shell_output("#{bin}/tev -V")
    assert_match "Alpöge", shell_output("#{bin}/tupa-epistemic-verifier riemann-audit")
    assert_match "115/115 mutants killed", shell_output("#{bin}/tupa-epistemic-verifier structural-selftest")
    assert_match "533/533 cheats caught", shell_output("#{bin}/tev check")
    assert_match "16/16 cheats caught", shell_output("#{bin}/tev af3")
    assert_match "16/16 traps (S=1.0000)", shell_output("#{bin}/tev pqc")
  end
end
