# typed: false
# frozen_string_literal: true

# Generated from the published v3.11.1 checksums. DO NOT EDIT.
class Dcs < Formula
  desc "CLI for Dilmune Cloud Services"
  homepage "https://dilmune.com"
  version "3.11.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.11.1/dcs_darwin_amd64.tar.gz"
      sha256 "660b1fc82358c7b207bde162fd40e8a88133dfe54d8e89d84884d14a9431c8b8"
      define_method(:install) do
        bin.install "dcs"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.11.1/dcs_darwin_arm64.tar.gz"
      sha256 "c165ce4c48653224f33778fe37baf47c9a6b05b546eef4205f1ab3e5af892ab6"
      define_method(:install) do
        bin.install "dcs"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.11.1/dcs_linux_amd64.tar.gz"
      sha256 "a2465ae4921968d13fac307c6318f48316988b1a40f98be2460a50b663194848"
      define_method(:install) do
        bin.install "dcs"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Dilmune/dcs-cli/releases/download/v3.11.1/dcs_linux_arm64.tar.gz"
      sha256 "76bfae7c8fb3dcc2b1eee930a20921ae19d9c924c2b925b9165e426b66782547"
      define_method(:install) do
        bin.install "dcs"
      end
    end
  end

  test do
    system "#{bin}/dcs", "version", "--json"
  end
end
