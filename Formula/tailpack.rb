# frozen_string_literal: true

# Use the native release archives so the CLI runs without npm or Cargo.
class Tailpack < Formula
  desc "Select Tailwind classes by component export and trace them to source"
  homepage "https://github.com/crosswind-labs/tailpack"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/crosswind-labs/tailpack/releases/download/v0.1.0/crosswindcss-tailpack-darwin-arm64-0.1.0.tgz"
      sha256 "d33a44a7dd69b4faa75f63c570bc41a9ca4c10b0999be78609843ab500fa5456"
    end

    on_intel do
      url "https://github.com/crosswind-labs/tailpack/releases/download/v0.1.0/crosswindcss-tailpack-darwin-x64-0.1.0.tgz"
      sha256 "e1a805293b20ecee87d3d93e5a16822eebd1d1080e9cdb4ae391ddae418eba90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crosswind-labs/tailpack/releases/download/v0.1.0/crosswindcss-tailpack-linux-arm64-0.1.0.tgz"
      sha256 "50fb7d311d8ec11df07432b4ba2b0f3305d18999c0cd0c4c2ee2b10be1c3eaa3"
    end

    on_intel do
      url "https://github.com/crosswind-labs/tailpack/releases/download/v0.1.0/crosswindcss-tailpack-linux-x64-0.1.0.tgz"
      sha256 "7f9d99d18484f8c2275cd29a75eecf39e5af5e39d6136e5c6e4e7165dcb0eae2"
    end
  end

  def install
    bin.install "bin/tailpack"
    pkgshare.install "THIRD_PARTY_NOTICES.txt", "third-party-sources"
  end

  test do
    assert_equal "tailpack #{version}", shell_output("#{bin}/tailpack --version").strip
    demo = JSON.parse(shell_output("#{bin}/tailpack demo --json"))
    assert demo.fetch("selected_without_sources")
    assert_path_exists prefix/"LICENSE"
    assert_path_exists pkgshare/"THIRD_PARTY_NOTICES.txt"
    refute_empty (pkgshare/"third-party-sources").glob("*.crate")
  end
end
