# typed: false
# frozen_string_literal: true

class ProtocGenOmnibufNano < Formula
  desc "Protocol Buffers compiler plugin for the OmniBuf Nano C99 embedded runtime"
  homepage "https://omnibuf.com/nano"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.8/protoc-gen-omnibuf-nano-darwin-arm64.tar.gz"
      sha256 "6542ee55310bd413005386ded4a227680a16cca7b94b74ca32b7a756601cfc62"
    else
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.8/protoc-gen-omnibuf-nano-darwin-amd64.tar.gz"
      sha256 "9cdebd468df059989ea38c6a51616ab5d82c39a9861064e5b5d7d0900a906611"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.8/protoc-gen-omnibuf-nano-linux-arm64.tar.gz"
      sha256 "f4a1450c453d73aca61992f27471fe9cb0c32dbd1de78e67f1ca2c4251afbc71"
    else
      url "https://github.com/omnibuf/omnibuf-nano/releases/download/v0.1.8/protoc-gen-omnibuf-nano-linux-amd64.tar.gz"
      sha256 "e929fd9c511714f229c56efe4d6182895db5ad3b397b5755fd611f12beed70f1"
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
