# typed: false
# frozen_string_literal: true

class ProtocGenOmnibufGo < Formula
  desc "Protocol Buffers compiler plugin for the OmniBuf Go implementation"
  homepage "https://omnibuf.com/go"
  version "0.2.17"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-go/releases/download/v0.2.17/protoc-gen-omnibuf-go-darwin-arm64.tar.gz"
      sha256 "b69e49f9a30debdf47c260874b8ac04c604d865d413dd77bfb56bee64fc55d78"
    else
      url "https://github.com/omnibuf/omnibuf-go/releases/download/v0.2.17/protoc-gen-omnibuf-go-darwin-amd64.tar.gz"
      sha256 "86e9770b8bc32e586af6a4194c4701202c3e5c13ff182abf5126d1d5ffbb1f3d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-go/releases/download/v0.2.17/protoc-gen-omnibuf-go-linux-arm64.tar.gz"
      sha256 "495fa6ade280576d1a9017df84a3f43a68af61e540828871059d8837a0eba355"
    else
      url "https://github.com/omnibuf/omnibuf-go/releases/download/v0.2.17/protoc-gen-omnibuf-go-linux-amd64.tar.gz"
      sha256 "a0b5c4b1ab46a8df3b4aaab6f2bc96d069c1dee5fc96e4fba031d394070071ce"
    end
  end

  def install
    binary = File.exist?("protoc-gen-omnibuf-go") ? "protoc-gen-omnibuf-go" : "protoc-gen-omnibuf"
    bin.install binary => "protoc-gen-omnibuf-go"
  end

  test do
    assert_predicate bin/"protoc-gen-omnibuf-go", :exist?
    assert_predicate bin/"protoc-gen-omnibuf-go", :executable?
  end
end
