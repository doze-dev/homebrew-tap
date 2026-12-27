# The standalone download: doze-broker for somebody without doze. In a doze project, `module kafka "events" {}` fetches its own.
class DozeBroker < Formula
  desc "Kafka-compatible broker in one small program, for development"
  homepage "https://doze-dev.com"
  version "0.2.11"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/doze-dev/doze-broker/releases/download/module/kafka/v#{version}/doze-broker_#{version}_darwin_arm64.tar.gz"
      sha256 "fb1613606cb807f971e385e7d21a2b8e505437251d0b395a1e00c9126d7933fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doze-dev/doze-broker/releases/download/module/kafka/v#{version}/doze-broker_#{version}_linux_amd64.tar.gz"
      sha256 "9434f524cf5bd1ed84a0d8107d3e04b27f07e10ce0bda96611de6aa3021c34ea"
    end
    on_arm do
      url "https://github.com/doze-dev/doze-broker/releases/download/module/kafka/v#{version}/doze-broker_#{version}_linux_arm64.tar.gz"
      sha256 "b9ab793e3ab421f6e116c4e7dc51f7df35666ceb587c1b282d312442e17f865e"
    end
  end

  def install
    bin.install "doze-broker"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      `doze-broker` listens on 127.0.0.1:9092, for this computer only, and keeps its data in ./data, in the folder you
      start it from. Ctrl-C stops it.
    EOS
  end

  test do
    assert_equal "doze-broker #{version}\n", shell_output("#{bin}/doze-broker --version")
  end
end
