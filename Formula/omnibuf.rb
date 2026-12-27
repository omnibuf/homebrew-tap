# typed: false
# frozen_string_literal: true

class Omnibuf < Formula
  desc "Fast, jq-style CLI and conformance runner for OmniBuf binary packets"
  homepage "https://omnibuf.com"
  version "0.1.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.7/omnibuf-darwin-arm64.tar.gz"
      sha256 "dc312a4fe5a3d5803dd90a4147f2199812514dc09dc6e20a3461d699fa1f6e4c"
    else
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.7/omnibuf-darwin-amd64.tar.gz"
      sha256 "3199d2adc5b970dfe5b1befc2226f7c83913ae34a27a521c3c73fa71c5700f6f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.7/omnibuf-linux-arm64.tar.gz"
      sha256 "07a2c3d2b1ffa4931dc875abc7f07e0156a9fbd8f2da7136a796f8909e80dcb5"
    else
      url "https://github.com/omnibuf/omnibuf-cli/releases/download/v0.1.7/omnibuf-linux-amd64.tar.gz"
      sha256 "b8e252f45ab530dfc4c1dd7e89a3e4d89db22e1808e5f96b85f26749531bb203"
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
