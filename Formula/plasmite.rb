class Plasmite < Formula
  desc "Plasmite CLI and C ABI SDK"
  homepage "https://github.com/sandover/plasmite"
  license "MIT"
  version "2.0.0"
  depends_on "pkgconf" => :test

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sandover/plasmite/releases/download/v2.0.0/plasmite_2.0.0_darwin_arm64.tar.gz"
      sha256 "c7bded04f7d4cf02ad06d0440bb9ee861c8d2f89a7f046f00ba9a2b716da6a35"
    else
      url "https://github.com/sandover/plasmite/releases/download/v2.0.0/plasmite_2.0.0_darwin_amd64.tar.gz"
      sha256 "66d066a0a1f6f089a9a9fc8d186d8221ae04e3602a9ac448fe9889db6f82ff25"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/sandover/plasmite/releases/download/v2.0.0/plasmite_2.0.0_linux_amd64.tar.gz"
    sha256 "b45ce92a5614cb2156be05093c0f8235b4c512aa4270a8a8a6a73208f2ea3375"
  end

  def install
    bin.install "bin/plasmite"
    bin.install "bin/pls"
    generate_completions_from_executable(bin/"plasmite", "completion")
    include.install "include/plasmite.h"
    (lib/"pkgconfig").install "lib/pkgconfig/plasmite.pc"
    if OS.mac?
      lib.install "lib/libplasmite.2.dylib"
    else
      lib.install "lib/libplasmite.so.2"
    end
    lib.install "lib/libplasmite.a" if File.exist?("lib/libplasmite.a")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plasmite --version")
    assert_path_exists bash_completion/"plasmite"
    assert_path_exists zsh_completion/"_plasmite"
    assert_path_exists fish_completion/"plasmite.fish"
    pc_version = shell_output("PKG_CONFIG_PATH=#{lib}/pkgconfig pkg-config --modversion plasmite").strip
    assert_equal version.to_s, pc_version
  end
end
