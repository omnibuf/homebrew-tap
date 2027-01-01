# typed: false
# frozen_string_literal: true

class OmnibufSqlite < Formula
  desc "Zero-dependency loadable SQLite extension for OmniBuf v1 binary columns"
  homepage "https://omnibuf.com/sqlite"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.1/omnibuf-sqlite-darwin-arm64.tar.gz"
      sha256 "399df2a1bf96c2eea5a4383ad4aee4955e644c767213630e81c1219dc1cd1612"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.1/omnibuf-sqlite-linux-arm64.tar.gz"
      sha256 "f285aa7b2cf47ec65083d24294ad0d79089689f88f46fb4d0a64f5d5bef7c260"
    end
    on_intel do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.1/omnibuf-sqlite-linux-amd64.tar.gz"
      sha256 "8a3198f5735166fa29dc10435cfcfba17aad350680f8ee3c53e0f2d81eebdfa7"
    end
  end

  def install
    if OS.mac?
      lib.install "omnibuf.dylib"
    else
      lib.install "omnibuf.so"
    end
  end

  def caveats
    <<~EOS
      Load the extension in SQLite with:
        .load #{opt_lib}/omnibuf
    EOS
  end

  test do
    ext = OS.mac? ? lib/"omnibuf.dylib" : lib/"omnibuf.so"
    assert_predicate ext, :exist?
  end
end
