# typed: false
# frozen_string_literal: true

class ProtocGenOmnibufNano < Formula
  desc "Protocol Buffers compiler plugin for the OmniBuf Nano C99 embedded runtime"
  homepage "https://omnibuf.com/nano"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.5/protoc-gen-omnibuf-nano-darwin-arm64.tar.gz"
      sha256 "055bc40137a56257367f26dc9232e2f9e3f7d990df170aa2c242d73100eb4e7c"
    else
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.5/protoc-gen-omnibuf-nano-darwin-amd64.tar.gz"
      sha256 "5c07dca5d2cf40c4817ac4d942b5a883dab1827a0a44f54bae08c688f36c05a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.5/protoc-gen-omnibuf-nano-linux-arm64.tar.gz"
      sha256 "e1cfb41fc185ec01f89dd84b9f49574bcd294ad14577e83f89604be9b8918080"
    else
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.5/protoc-gen-omnibuf-nano-linux-amd64.tar.gz"
      sha256 "81e8c61d7871ad7b45d3dc853bfc847a1358ee101fe8228ded2503efede1c37b"
    end
  end

  def install
    bin.install "protoc-gen-omnibuf-nano"
  end

  test do
    assert_predicate bin/"protoc-gen-omnibuf-nano", :exist?
    assert_predicate bin/"protoc-gen-omnibuf-nano", :executable?
  end
end
