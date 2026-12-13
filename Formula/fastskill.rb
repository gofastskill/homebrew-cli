# typed: false
# frozen_string_literal: true

class Fastskill < Formula
  desc "Skill package manager and operational toolkit"
  homepage "https://gofastskill.com"
  version "0.9.283"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.283/fastskill-aarch64-apple-darwin.tar.gz"
      sha256 "92d9420e7c9bed9a2429bde7aff8c81d277fd4484bb073756103663573ad279d"
    end

    on_intel do
      url "https://get.gofastskill.com/fastskill/v/0.9.283/fastskill-x86_64-apple-darwin.tar.gz"
      sha256 "4d4da3d410200b65e4bc7238c050b36aca3bde28f2229607faad32f13a542556"
    end
  end

  on_linux do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.283/fastskill-aarch64-unknown-linux-musl.tar.gz"
      sha256 "439027c5db14cb64e89c94638d9538853fbd4c7377d90ce0a9ed739c5d0b9135"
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
        url "https://get.gofastskill.com/fastskill/v/0.9.283/fastskill-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "8ac23c5186970860b19061081b55ac9ecb3b42723d2d6d983d701f2d33c65321"
      else
        url "https://get.gofastskill.com/fastskill/v/0.9.283/fastskill-x86_64-unknown-linux-musl.tar.gz"
        sha256 "0786232076c8cd5888f6ea8caf6805ba5b27746c478258450e868dfab572fd27"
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
