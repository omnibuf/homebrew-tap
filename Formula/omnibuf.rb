# typed: false
# frozen_string_literal: true

class Omnibuf < Formula
  desc "Fast, jq-style CLI and conformance runner for OmniBuf binary packets"
  homepage "https://omnibuf.com"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.8/omnibuf-darwin-arm64.tar.gz"
      sha256 "bebf85a7d79f415bb68cd24de25006674e8eba04927d05b65576b634ebe1758b"
    else
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.8/omnibuf-darwin-amd64.tar.gz"
      sha256 "597f6c9e8928ca4cf8151618b615a9d8dfcf1a2b1185dad2215d4d5a4f8169b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.8/omnibuf-linux-arm64.tar.gz"
      sha256 "081b0dacbf6084798a40191f61319040ce760d711a6a131a3382436b1b04f7cc"
    else
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.8/omnibuf-linux-amd64.tar.gz"
      sha256 "5b523491e9c405cc68bb14cfe6f67ab3fba85402fed1348347a138520b454775"
    end
  end

  def install
    bin.install "omnibuf"
  end

  test do
    assert_match "omnibuf", shell_output("#{bin}/omnibuf --version")
    packet = pipe_output("#{bin}/omnibuf", '{"asn":64512,"router":"edge-01"}')
    out = pipe_output("#{bin}/omnibuf -r '.router'", packet)
    assert_equal "edge-01\n", out
  end
end
