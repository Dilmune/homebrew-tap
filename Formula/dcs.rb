# typed: false
# frozen_string_literal: true

# Generated from the published v3.13.0 checksums. DO NOT EDIT.
class Dcs < Formula
  desc "CLI for Dilmune Cloud Services"
  homepage "https://dilmune.com"
  version "3.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.13.0/dcs_darwin_amd64.tar.gz"
      sha256 "8c15859fbf44796ed9b180eb5f539ff1a4153270e93f21ebfaef72a74615fe4a"
      define_method(:install) do
        bin.install "dcs"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.13.0/dcs_darwin_arm64.tar.gz"
      sha256 "bb7bd163ad29abaacc08489b2a64202f9d729cb8b1137cd89abb4f950bea2c23"
      define_method(:install) do
        bin.install "dcs"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.13.0/dcs_linux_amd64.tar.gz"
      sha256 "36fe64dbf655f16d2e9cc98a62ed2b583188806368ee360c3f7112cf807adc0f"
      define_method(:install) do
        bin.install "dcs"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.13.0/dcs_linux_arm64.tar.gz"
      sha256 "22e83b7392f8c706d03c815ac8a9689c504cad742d7eea84907c02b465a9ce47"
      define_method(:install) do
        bin.install "dcs"
      end
    end
  end

  test do
    system "#{bin}/dcs", "version", "--json"
  end
end
