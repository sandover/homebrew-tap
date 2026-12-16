class Plasmite < Formula
  desc "Plasmite CLI and C ABI SDK"
  homepage "https://github.com/sandover/plasmite"
  license "MIT"
  version "2.0.4"
  depends_on "pkgconf" => :test

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sandover/plasmite/releases/download/v2.0.4/plasmite_2.0.4_darwin_arm64.tar.gz"
      sha256 "c23674db09b113bc5f44db729c9337ebc0b475aca6ad7b37590e0917cf04faf3"
    else
      url "https://github.com/sandover/plasmite/releases/download/v2.0.4/plasmite_2.0.4_darwin_amd64.tar.gz"
      sha256 "1df35ccfa9d7a727a2a52b41da7a45895bea71e27e49f8063989fbefa520825c"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/sandover/plasmite/releases/download/v2.0.4/plasmite_2.0.4_linux_amd64.tar.gz"
    sha256 "6da3de3dd73983111abf7d5264d29b1071c7a554158efc1e398a6058716deed6"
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
