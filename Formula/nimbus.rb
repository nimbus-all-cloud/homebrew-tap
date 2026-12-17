# typed: false
# frozen_string_literal: true

class Nimbus < Formula
  desc "Local AWS, Azure, and GCP multi-cloud emulator and testing toolchain"
  homepage "https://github.com/nimbus-all-cloud/emulator"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nimbus-all-cloud/cli/releases/download/v1.2.1/nimbus_1.2.1_darwin-arm64.tar.gz"
      sha256 "bb435540b6eec372e9a9ac07092ecb2f52adff99b70e24ded89adf1a5d81b064"

    end
    if Hardware::CPU.intel?
      url "https://github.com/nimbus-all-cloud/cli/releases/download/v1.2.1/nimbus_1.2.1_darwin-amd64.tar.gz"
      sha256 "1ccaa2ae125bddbddc04c00b1396ab554aecb869c236fa1eb335a8e4bd0f926c"

    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nimbus-all-cloud/cli/releases/download/v1.2.1/nimbus_1.2.1_linux-arm64.tar.gz"
      sha256 "fa72e11e8be0055ac31d343efcceac4465bf2b2570044b20b9fa5b2d1d2a75bf"

    end
    if Hardware::CPU.intel?
      url "https://github.com/nimbus-all-cloud/cli/releases/download/v1.2.1/nimbus_1.2.1_linux-amd64.tar.gz"
      sha256 "17398f85074f534345360ea8e36520a236777f3d38ebef2458d0637e12cabb83"

    end
  end

  def install
    platform = if OS.mac?
      Hardware::CPU.arm? ? "darwin-arm64" : "darwin-amd64"
    else
      Hardware::CPU.arm? ? "linux-arm64" : "linux-amd64"
    end
    bin.install "nimbus_1.2.1_#{platform}/nimbus"
  end

  test do
    system bin/"nimbus", "version"
  end
end
