# typed: false
# frozen_string_literal: true

class OmnibufSqlite < Formula
  desc "Zero-dependency loadable SQLite extension for OmniBuf v1 binary columns"
  homepage "https://omnibuf.com/tooling/databases"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.0/omnibuf-sqlite-darwin-arm64.tar.gz"
      sha256 "266e83bdf343cc0c733b65b87999632badb9e9aca3008799230d1f1e0093a406"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.0/omnibuf-sqlite-linux-arm64.tar.gz"
      sha256 "ce75634de1b5dd95a1b115110e4c6050e782c0d692f72f6c8c9304a8cdc0e77d"
    end
    on_intel do
      url "https://github.com/omnibuf/omnibuf-sqlite/releases/download/v0.1.0/omnibuf-sqlite-linux-amd64.tar.gz"
      sha256 "7a62a3ec28b5a65ff645d061956f0efd47058e7dee412cd24d5d1ac3db15b987"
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
