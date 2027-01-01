# typed: false
# frozen_string_literal: true

# Generated from the published v3.12.0 checksums. DO NOT EDIT.
class Dcs < Formula
  desc "CLI for Dilmune Cloud Services"
  homepage "https://dilmune.com"
  version "3.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.12.0/dcs_darwin_amd64.tar.gz"
      sha256 "8e4bce6d6da16061ec76312ea9dfa0e598f0dcc45cda304eec7f3a30c5217c09"
      define_method(:install) do
        bin.install "dcs"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.12.0/dcs_darwin_arm64.tar.gz"
      sha256 "da9488af7aa7fb2d776c6ae937880c3d59bac4f3475e49515dd9bf4fdcddeaa6"
      define_method(:install) do
        bin.install "dcs"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.12.0/dcs_linux_amd64.tar.gz"
      sha256 "92555853901d06f818e197b854b6ab39623f8c281164ceb5812cb9a9ba4a8dfa"
      define_method(:install) do
        bin.install "dcs"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.12.0/dcs_linux_arm64.tar.gz"
      sha256 "f30411fd30121169d672f4df80751d54cf49894dea167ce063255d1774b48a5f"
      define_method(:install) do
        bin.install "dcs"
      end
    end
  end

  test do
    system "#{bin}/dcs", "version", "--json"
  end
end
