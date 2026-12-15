# typed: false
# frozen_string_literal: true

class Fastskill < Formula
  desc "Skill package manager and operational toolkit"
  homepage "https://gofastskill.com"
  version "0.9.284"
  license "Apache-2.0"

  on_linux do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.284/fastskill-aarch64-unknown-linux-musl.tar.gz"
      sha256 "740776243ace2ef1e16dd0a03713bbbab36e316b2b2f0a95aeed9f99e2906efb"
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
        url "https://get.gofastskill.com/fastskill/v/0.9.284/fastskill-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "1f91637bd2db16ffc3361c57850da4fff122f124aace9a42764dd6718d56c010"
      else
        url "https://get.gofastskill.com/fastskill/v/0.9.284/fastskill-x86_64-unknown-linux-musl.tar.gz"
        sha256 "1367b1e9017db9cd29853a71fd7b82254878682cc0ba78b91efd2a5f22d1e07c"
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
