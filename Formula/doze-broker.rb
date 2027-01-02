# The standalone download: doze-broker for somebody without doze. In a doze project, `module kafka "events" {}` fetches its own.
class DozeBroker < Formula
  desc "Kafka-compatible broker in one small program, for development"
  homepage "https://doze-dev.com"
  version "0.2.13"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/doze-dev/doze-broker/releases/download/module/kafka/v#{version}/doze-broker_#{version}_darwin_arm64.tar.gz"
      sha256 "e0c225c5dcc61064ccf99970e4ebb295e54136b4fcfd764eb67ab3976c948213"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/doze-dev/doze-broker/releases/download/module/kafka/v#{version}/doze-broker_#{version}_linux_amd64.tar.gz"
      sha256 "7ea4ed38e9ce13408ad11f5881bd9be619d31e38b34f33bb51d466b881277548"
    end
    on_arm do
      url "https://github.com/doze-dev/doze-broker/releases/download/module/kafka/v#{version}/doze-broker_#{version}_linux_arm64.tar.gz"
      sha256 "b4a549c0ebeca276db7bee363cd0b7913be3c25d9eb2d7a37a055d9048ba23cb"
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
