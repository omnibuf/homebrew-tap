# typed: false
# frozen_string_literal: true

class ProtocGenOmnibufGo < Formula
  desc "Protocol Buffers compiler plugin for the OmniBuf Go implementation"
  homepage "https://omnibuf.com/go"
  version "0.2.19"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-go/releases/download/v0.2.19/protoc-gen-omnibuf-go-darwin-arm64.tar.gz"
      sha256 "7668995c761a517bcaedc2b0ac94b7ceb6e0331c2f56cc0aeada801afa6b9ee9"
    else
      url "https://github.com/omnibuf/omnibuf-go/releases/download/v0.2.19/protoc-gen-omnibuf-go-darwin-amd64.tar.gz"
      sha256 "aeae068287103b4d996225eddace30a55f394c8901158d1f094966559da6f110"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-go/releases/download/v0.2.19/protoc-gen-omnibuf-go-linux-arm64.tar.gz"
      sha256 "acf198692936a287a3612da7ea24725f8a190c8c88e88aa3ff86d8360007e8d9"
    else
      url "https://github.com/omnibuf/omnibuf-go/releases/download/v0.2.19/protoc-gen-omnibuf-go-linux-amd64.tar.gz"
      sha256 "efb1933a41bb59aac8ae15c5bc309ea485185ee060a6d56863f4d7a224386579"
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
