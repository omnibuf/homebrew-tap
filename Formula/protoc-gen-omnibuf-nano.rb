# typed: false
# frozen_string_literal: true

class ProtocGenOmnibufNano < Formula
  desc "Protocol Buffers compiler plugin for the OmniBuf Nano C99 embedded runtime"
  homepage "https://omnibuf.com/nano"
  version "0.1.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.6/protoc-gen-omnibuf-nano-darwin-arm64.tar.gz"
      sha256 "add5e851ede3036ad8430cb9dfcb509eddb7af964c8d2b76afccf197ba60f0fc"
    else
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.6/protoc-gen-omnibuf-nano-darwin-amd64.tar.gz"
      sha256 "78318e9d5ad81f422eb22fe0799a0e536688683f3b88eb7ad30f598f7e046fab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.6/protoc-gen-omnibuf-nano-linux-arm64.tar.gz"
      sha256 "0245a2b4e329b696d237a86547488bce6c57302f33ef8cc90de16a0497a5bdba"
    else
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.6/protoc-gen-omnibuf-nano-linux-amd64.tar.gz"
      sha256 "c4e453f89e6a809876bcce1f9e3974aa309fe5b831f640a8dc15adffe001cd4e"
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
