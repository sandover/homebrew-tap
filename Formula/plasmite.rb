class Plasmite < Formula
  desc "Plasmite CLI and C ABI SDK"
  homepage "https://github.com/sandover/plasmite"
  license "MIT"
  version "2.0.2"
  depends_on "pkgconf" => :test

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sandover/plasmite/releases/download/v2.0.2/plasmite_2.0.2_darwin_arm64.tar.gz"
      sha256 "143ca3cdffbb3e861553a74e05e8b46c64d3fe15cf7d58a6ce759acd9cd51b1f"
    else
      url "https://github.com/sandover/plasmite/releases/download/v2.0.2/plasmite_2.0.2_darwin_amd64.tar.gz"
      sha256 "c626eaeae9ef5841dcf52b973ed8f5966e43f19e1545f98499c7c1b4d4193c0f"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/sandover/plasmite/releases/download/v2.0.2/plasmite_2.0.2_linux_amd64.tar.gz"
    sha256 "84606bb421cf4de7925fe3f0ad36bbc40d985bcb8541b5d4ec24a77be177113a"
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
