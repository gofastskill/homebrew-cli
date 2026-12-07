# typed: false
# frozen_string_literal: true

class Fastskill < Formula
  desc "Skill package manager and operational toolkit"
  homepage "https://gofastskill.com"
  version "0.9.282"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.282/fastskill-aarch64-apple-darwin.tar.gz"
      sha256 "ad019fc743b614949aabbd24240d75be5e04b8e71f66220ae854bb06e0672263"
    end

    on_intel do
      url "https://get.gofastskill.com/fastskill/v/0.9.282/fastskill-x86_64-apple-darwin.tar.gz"
      sha256 "98985cca581c6329cd7f182bef5f86d575a2fa4b947aa97512464b9bc92b6ef2"
    end
  end

  on_linux do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.282/fastskill-aarch64-unknown-linux-musl.tar.gz"
      sha256 "45c556796dee1b2ff6d2207c8072dd3b3158c8d5c5fe9255638cbb0b36994e15"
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
        url "https://get.gofastskill.com/fastskill/v/0.9.282/fastskill-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "a1335e768215c2fdea39e821dcb1bb39d460b2c1ad94a59dbbb5816b5da2fece"
      else
        url "https://get.gofastskill.com/fastskill/v/0.9.282/fastskill-x86_64-unknown-linux-musl.tar.gz"
        sha256 "66a726729eee09585d77b83145036301a6b0f0e4dfb97e2d1572cab8d653c39a"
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
