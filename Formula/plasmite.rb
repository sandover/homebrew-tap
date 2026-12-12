class Plasmite < Formula
  desc "Plasmite CLI and C ABI SDK"
  homepage "https://github.com/sandover/plasmite"
  license "MIT"
  version "2.0.3"
  depends_on "pkgconf" => :test

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sandover/plasmite/releases/download/v2.0.3/plasmite_2.0.3_darwin_arm64.tar.gz"
      sha256 "ffb82df585df4485e6de1eda7a1ef94fd5c9c56acb345778648b8a7a279a93cd"
    else
      url "https://github.com/sandover/plasmite/releases/download/v2.0.3/plasmite_2.0.3_darwin_amd64.tar.gz"
      sha256 "446770482d3b2d7b733707693c79586a13ca74a1e8901da2bccbab7171bff305"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/sandover/plasmite/releases/download/v2.0.3/plasmite_2.0.3_linux_amd64.tar.gz"
    sha256 "365666ea9c3ce1bcb26fa30615c30cae75d49987108866b9014052cc5ec36099"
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
