# SPDX-License-Identifier: GPL-3.0-or-later
# Official Homebrew formula for Lx8 Labs — Tupã Epistemic Verifier (zero-dependency Rust/WASM).
# Install:
#   brew tap LX8/tap
#   brew install tupa-epistemic-verifier

class TupaEpistemicVerifier < Formula
  desc "Zero-dependency Rust/WASM verifier for Lean 4, 3D biophysics & 180/180 epistemic checks"
  homepage "https://github.com/LX8/tupa-epistemic-verifier"
  url "https://github.com/LX8/tupa-epistemic-verifier/archive/refs/tags/v0.19.0.tar.gz"
  sha256 "70bd49ce8e34125e3d63d23676d8359b71e228297a899f72239377e91699d4ec"
  license "GPL-3.0-or-later"
  head "https://github.com/LX8/tupa-epistemic-verifier.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Alpöge", shell_output("#{bin}/tupa-epistemic-verifier riemann-audit")
    assert_match "115/115 mutants killed", shell_output("#{bin}/tupa-epistemic-verifier structural-selftest")
    assert_match "180/180 cheats caught", shell_output("#{bin}/tupa-epistemic-verifier verify-verifiers")
  end
end
