# typed: false
# frozen_string_literal: true

class Omnibuf < Formula
  desc "Fast, jq-style CLI and conformance runner for OmniBuf binary packets"
  homepage "https://omnibuf.com"
  version "0.1.9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.9/omnibuf-darwin-arm64.tar.gz"
      sha256 "85b69b8e0129037652932a6c6815c310c7aa8e7949bacce915337531a7794127"
    else
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.9/omnibuf-darwin-amd64.tar.gz"
      sha256 "c52fc5c92115b7722a12e24aca93e6bb606a0d01dfa9087a502e3b17de6c8cff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.9/omnibuf-linux-arm64.tar.gz"
      sha256 "b9055a6625c4b0484f2f14dfe9358a40b0d58b424b064fdc54c08aa744c50af0"
    else
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.9/omnibuf-linux-amd64.tar.gz"
      sha256 "80a7e99ef0fc05499e098aba7a05c9e425b7bb93a8646982054521dc3790ec01"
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
