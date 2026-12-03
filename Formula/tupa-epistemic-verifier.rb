# SPDX-License-Identifier: GPL-3.0-or-later
# Official Homebrew formula for Lx8 Labs — Tupã Epistemic Verifier (zero-dependency Rust/WASM).
# Install:
#   brew tap LX8/tap
#   brew install tupa-epistemic-verifier

class TupaEpistemicVerifier < Formula
  desc "Zero-dependency Rust/WASM engine for Lean 4, epistemic & biomolecular verification"
  homepage "https://github.com/LX8/tupa-epistemic-verifier"
  url "https://github.com/LX8/tupa-epistemic-verifier/archive/refs/tags/v0.17.0.tar.gz"
  sha256 "f0bfd4f1bed976372d591cbea6dcbdcc04e86ca30447c30775c996db814b0399"
  license "GPL-3.0-or-later"
  head "https://github.com/LX8/tupa-epistemic-verifier.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Alpöge", shell_output("#{bin}/tupa-epistemic-verifier riemann-audit")
    assert_match "115/115 mutants killed", shell_output("#{bin}/tupa-epistemic-verifier structural-selftest")
  end
end
