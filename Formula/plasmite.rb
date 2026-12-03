class Plasmite < Formula
  desc "Plasmite CLI and C ABI SDK"
  homepage "https://github.com/sandover/plasmite"
  license "MIT"
  version "2.0.1"
  depends_on "pkgconf" => :test

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sandover/plasmite/releases/download/v2.0.1/plasmite_2.0.1_darwin_arm64.tar.gz"
      sha256 "27e5b60f428de4158037cffd7e300d20a2521f33f154b856241d2e25ff845eca"
    else
      url "https://github.com/sandover/plasmite/releases/download/v2.0.1/plasmite_2.0.1_darwin_amd64.tar.gz"
      sha256 "cbf9a94c0ec97b015d9c0c52f555fa25bfa02453f364e28f81bc01ec40455707"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/sandover/plasmite/releases/download/v2.0.1/plasmite_2.0.1_linux_amd64.tar.gz"
    sha256 "1676343f1f69134e250d4057fa6cff8680c12184c95c5570ccd424d97256aa08"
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
