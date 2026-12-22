class Mihound < Formula
  desc "Manage and control mihomo proxy services"
  homepage "https://github.com/DINGDANGMAOUP/mihound"
  version "2.3.0"
  license "MIT"

  livecheck do
    url :homepage
    regex(/^cli-v(\d+\.\d+\.\d+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/DINGDANGMAOUP/mihound/releases/download/cli-v2.3.0/mihound-darwin-arm64.tar.gz"
      sha256 "ba888792b19d2c5d443f21d48029ffac4f22c875fd0d5278f89e5ae511084fdc"
    end
    on_intel do
      url "https://github.com/DINGDANGMAOUP/mihound/releases/download/cli-v2.3.0/mihound-darwin-amd64.tar.gz"
      sha256 "19ad16021be37dc8221b276d48d561c0b29bb2dfe7eb7f1ddcd77c853dc09d3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DINGDANGMAOUP/mihound/releases/download/cli-v2.3.0/mihound-linux-arm64.tar.gz"
      sha256 "5f9d9031a4d61c30653230d715fedd53c8b007bcb2cbc65e48a7292a7dd75d18"
    end
    on_intel do
      url "https://github.com/DINGDANGMAOUP/mihound/releases/download/cli-v2.3.0/mihound-linux-amd64.tar.gz"
      sha256 "daebcf8c04de6aab3a24b8464269fb7f550206e04545a41d401d14a1e057fe6f"
    end
  end

  def install
    bin.install "mihound"
    doc.install "LICENSE", "THIRD-PARTY-NOTICES.txt", "RUST-COPYRIGHT.html"
  end

  def caveats
    <<~EOS
      Upgrading from mihomo-rs? Check your existing kernel before starting another.
        mihound config path --json
        mihound service status

      MiHound reuses ~/.config/mihomo-rs when ~/.config/mihound is absent.
      If both exist, select the intended directory with MIHOMO_HOME.
      For a legacy process, use --controller for live queries. Keep mihomo-rs
      until your scripts and startup jobs use mihound.
    EOS
  end
end
