# SPDX-FileCopyrightText: 2026 Alexei Lemos Cavalcante Ferreira <ferreira.alexei@gmail.com>
# SPDX-License-Identifier: GPL-3.0-or-later
# Official Homebrew formula for Lx8 Labs — Tupã Epistemic Verifier (zero-dependency Rust/WASM).
# Install:
#   brew tap LX8/tap
#   brew install tupa-epistemic-verifier

class TupaEpistemicVerifier < Formula
  desc "Zero-dependency Rust/WASM verifier (tev): Lean 4, AF3, PQC & 351/351 checks"
  homepage "https://github.com/LX8/tupa-epistemic-verifier"
  url "https://github.com/LX8/tupa-epistemic-verifier/archive/refs/tags/v0.21.0.tar.gz"
  sha256 "d7b46cbd160732fe1ec4e9f84ef84b82967ba12e51678908e67b7418768098c0"
  license "GPL-3.0-or-later"
  head "https://github.com/LX8/tupa-epistemic-verifier.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "tupa-epistemic-verifier 0.21.0", shell_output("#{bin}/tev -V")
    assert_match "Alpöge", shell_output("#{bin}/tupa-epistemic-verifier riemann-audit")
    assert_match "115/115 mutants killed", shell_output("#{bin}/tupa-epistemic-verifier structural-selftest")
    assert_match "351/351 cheats caught", shell_output("#{bin}/tev check")
    assert_match "16/16 cheats caught", shell_output("#{bin}/tev af3")
    assert_match "16/16 traps (S=1.0000)", shell_output("#{bin}/tev pqc")
  end
end
