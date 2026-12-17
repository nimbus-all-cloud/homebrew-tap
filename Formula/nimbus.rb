# typed: false
# frozen_string_literal: true

class Nimbus < Formula
  desc "Local AWS, Azure, and GCP multi-cloud emulator and testing toolchain"
  homepage "https://github.com/nimbus-all-cloud/emulator"
  version "1.2.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nimbus-all-cloud/cli/releases/download/v#{version}/nimbus_#{version}_darwin_arm64.tar.gz"
      sha256 "bb435540b6eec372e9a9ac07092ecb2f52adff99b70e24ded89adf1a5d81b064"

      def install
        bin.install "nimbus"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/nimbus-all-cloud/cli/releases/download/v#{version}/nimbus_#{version}_darwin_amd64.tar.gz"
      sha256 "1ccaa2ae125bddbddc04c00b1396ab554aecb869c236fa1eb335a8e4bd0f926c"

      def install
        bin.install "nimbus"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nimbus-all-cloud/cli/releases/download/v#{version}/nimbus_#{version}_linux_arm64.tar.gz"
      sha256 "fa72e11e8be0055ac31d343efcceac4465bf2b2570044b20b9fa5b2d1d2a75bf"

      def install
        bin.install "nimbus"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/nimbus-all-cloud/cli/releases/download/v#{version}/nimbus_#{version}_linux_amd64.tar.gz"
      sha256 "17398f85074f534345360ea8e36520a236777f3d38ebef2458d0637e12cabb83"

      def install
        bin.install "nimbus"
      end
    end
  end

  test do
    system "#{bin}/nimbus", "version"
  end
end
