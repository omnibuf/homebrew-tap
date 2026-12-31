# typed: false
# frozen_string_literal: true

class ProtocGenOmnibufNano < Formula
  desc "Protocol Buffers compiler plugin for the OmniBuf Nano C99 embedded runtime"
  homepage "https://omnibuf.com/nano"
  version "0.1.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.7/protoc-gen-omnibuf-nano-darwin-arm64.tar.gz"
      sha256 "382c789caeeac8da0afb23ad544d53c95bf154c285d318301bdfa1eb33457e0a"
    else
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.7/protoc-gen-omnibuf-nano-darwin-amd64.tar.gz"
      sha256 "451f8958e6508f07fa221831270fbef6354cada05be0da2bb53cf48d2c66bed4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.7/protoc-gen-omnibuf-nano-linux-arm64.tar.gz"
      sha256 "0466703f246ae98c49656720eb8245716336994cfca2fad25fbd1b97bd008ae4"
    else
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.7/protoc-gen-omnibuf-nano-linux-amd64.tar.gz"
      sha256 "2277549f32c0e5508f8b6422a359bf58900e7295bc78a8b54bed60133bfcdab2"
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
