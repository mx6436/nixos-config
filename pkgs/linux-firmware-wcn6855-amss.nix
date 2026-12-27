{ fetchurl, runCommand }:

let
  hw20 = fetchurl {
    url = "https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261124/ath11k/WCN6855/hw2.0/amss.bin";
    hash = "sha256-4Ssj3cS40tKhCmUaXW/c0A9g/K6ITSz12tF2JyEfzf0=";
  };
  nfa765 = fetchurl {
    url = "https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261124/ath11k/WCN6855/hw2.0/nfa765/amss.bin";
    hash = "sha256-jLXmOHfHz9xQAqfSi8XX99IDaBg+b5OxLJd7/QNRx7c=";
  };
in
runCommand "linux-firmware-wcn6855-amss-20261124" { } ''
  for hw in hw2.0 hw2.1; do
    install -Dm444 ${hw20} $out/lib/firmware/ath11k/WCN6855/$hw/amss.bin
    install -Dm444 ${nfa765} $out/lib/firmware/ath11k/WCN6855/$hw/nfa765/amss.bin
  done
''
