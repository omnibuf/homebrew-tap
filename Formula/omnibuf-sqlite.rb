# typed: false
# frozen_string_literal: true

class OmnibufSqlite < Formula
  desc "Zero-dependency loadable SQLite extension for OmniBuf v1 binary columns"
  homepage "https://omnibuf.com/sqlite"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.2/omnibuf-sqlite-darwin-arm64.tar.gz"
      sha256 "10550a4d39031ffc71b94f909dbfca737f2a935045e687260d1d083db4fca141"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.2/omnibuf-sqlite-linux-arm64.tar.gz"
      sha256 "fbc069909a3e1ac3d563017f5c5c7ac4d5759045384859ecfadda9276bda4718"
    end
    on_intel do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.2/omnibuf-sqlite-linux-amd64.tar.gz"
      sha256 "20b2f69f46ddaebb153adc4a65cf2ee251885d8b9fd810a4eac17cb9d84c1f08"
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
