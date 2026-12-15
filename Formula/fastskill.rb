# typed: false
# frozen_string_literal: true

class Fastskill < Formula
  desc "Skill package manager and operational toolkit"
  homepage "https://gofastskill.com"
  version "0.9.285"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.285/fastskill-aarch64-apple-darwin.tar.gz"
      sha256 "ec7d881e223e82854a28339f45992eab2e10875a0f8b832f8f6debd813fed976"
    end

    on_intel do
      url "https://get.gofastskill.com/fastskill/v/0.9.285/fastskill-x86_64-apple-darwin.tar.gz"
      sha256 "45b207457b184175121bc0dec7f7eb0f74ab7e192fe0b2f4c6272ba9e506b3a7"
    end
  end

  on_linux do
    on_arm do
      url "https://get.gofastskill.com/fastskill/v/0.9.285/fastskill-aarch64-unknown-linux-musl.tar.gz"
      sha256 "34be9f93093604f9d5db8f6c3d3dcb15d635b8bf7b94fe76a55391709dadbd8d"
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
        url "https://get.gofastskill.com/fastskill/v/0.9.285/fastskill-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "a3e0cdd72e4eb1732708bd0a129818ced61f2112bfbf39e5e8d4551865a7623e"
      else
        url "https://get.gofastskill.com/fastskill/v/0.9.285/fastskill-x86_64-unknown-linux-musl.tar.gz"
        sha256 "5622672a9e2975e1bf06fa2bb456f5d0dc7557dca38e51280cc6985e248fab27"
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
