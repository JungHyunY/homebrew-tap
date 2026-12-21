class Yoondb < Formula
  desc "Single-file embedded Rust knowledge graph DBMS & deterministic context compiler"
  homepage "https://github.com/JungHyunY/yoondb"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JungHyunY/yoondb/releases/download/v0.5.0/yoondb-v0.5.0-macos-aarch64.tar.gz"
      sha256 "700508ef0c0d4fb3530e13b6fbc477a42203dfc988633b967a425e3e1ef269f4"
    end

    on_intel do
      url "https://github.com/JungHyunY/yoondb/releases/download/v0.5.0/yoondb-v0.5.0-macos-x86_64.tar.gz"
      sha256 "64bcb8080516e4c8e05c5b10bee60cb43eb2ad03e7a2c43180b674ff4a469396"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/JungHyunY/yoondb/releases/download/v0.5.0/yoondb-v0.5.0-linux-x86_64-gnu.tar.gz"
      sha256 "f24bcb852e03952276a93d5b68ef77fa8c2329725657d0e5ffabe3befa36ccdf"
    end
  end

  def install
    bin.install "yoondb"
    if OS.mac?
      lib.install "libyoondb_ffi.dylib"
    else
      lib.install "libyoondb_ffi.so"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yoondb --version")
  end
end
