# typed: false
# frozen_string_literal: true

class Fastskill < Formula
  desc "Skill package manager and operational toolkit"
  homepage "https://gofastskill.com"
  version "0.9.281"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.281/fastskill-aarch64-apple-darwin.tar.gz"
      sha256 "cc7c19863f3d8bf62d110135ff1448e5458d176c55699be12d5e48979e17c905"
    end

    on_intel do
      url "https://get.gofastskill.com/fastskill/v/0.9.281/fastskill-x86_64-apple-darwin.tar.gz"
      sha256 "050605706725496d7c3029b446c4e7d606d6193b78491f296599453526762c83"
    end
  end

  on_linux do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.281/fastskill-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b14fd54bacb93e5e6b4369feaf2b12c2666f0b45d753fa31499f2eed6b87c762"
    end

    on_intel do
      # glibc 2.38 or newer takes the glibc build; older or none (musl, as on
      # Alpine) takes the static one.
      glibc_version = begin
        `ldd --version 2>&1`.lines.first.to_s[/(\d+\.\d+)/].to_f
      rescue
        0
      end

      if glibc_version >= 2.38
        url "https://get.gofastskill.com/fastskill/v/0.9.281/fastskill-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "06822c338da8d060c3f745469eb1e948abafdfaf510fc648ad3ca640f08440f9"
      else
        url "https://get.gofastskill.com/fastskill/v/0.9.281/fastskill-x86_64-unknown-linux-musl.tar.gz"
        sha256 "30c0dcd565216235cfcbde630ea89270625e6ad77c28931b1a2557acfbe746c5"
      end
    end
  end

  def install
    bin.install "fastskill"
  end

  test do
    system bin/"fastskill", "--version"
  end
end
