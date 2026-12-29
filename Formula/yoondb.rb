class Yoondb < Formula
  desc "Single-file embedded Rust knowledge graph DBMS & deterministic context compiler"
  homepage "https://github.com/JungHyunY/yoondb"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JungHyunY/yoondb/releases/download/v0.6.0/yoondb-v0.6.0-macos-aarch64.tar.gz"
      sha256 "03fed476097f8f7260ac3b50cc2e474947beebbafa611c157cd6cbf525b0f2b8"
    end

    on_intel do
      url "https://github.com/JungHyunY/yoondb/releases/download/v0.6.0/yoondb-v0.6.0-macos-x86_64.tar.gz"
      sha256 "c9bd948a4e0f70dfb5b7dc112aedc910d21bf21385ad7049b4947cdc026d90ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/JungHyunY/yoondb/releases/download/v0.6.0/yoondb-v0.6.0-linux-x86_64-gnu.tar.gz"
      sha256 "0859f54bd97ea4689e99d6f1ef0c0f11d4538bd9f1f9c168f0810ee66f8f28f1"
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
