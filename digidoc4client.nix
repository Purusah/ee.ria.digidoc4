{
  lib,
  stdenv,
  fetchgit,
  fetchurl,
  makeDesktopItem,

  cmake,
  flatbuffers,
  gettext,
  libdigidocpp,
  libxml2,
  openldap,
  opensc,
  openssl,
  pcsclite,
  pkg-config,
  python3,
  qt6,
  zlib,
}:

let
  euLotl = fetchurl {
    url = "https://ec.europa.eu/tools/lotl/eu-lotl.xml";
    hash = "sha256-QQSUHkwm8E1msTge0nubJKu3YXUC42XNMhpE+N7MZmM=";

  };
  eeTsl = fetchurl {
    url = "https://sr.riik.ee/tsl/estonian-tsl.xml";
    hash = "sha256-jmt5k9PZo9LbdJqmiIN8RfEj/Ow0XKgw0/oAHsUYd00=";
  };

  configJson = fetchurl {
    url = "https://id.eesti.ee/config.json";
    hash = "sha256-xFhM35YPzffIuga0VFtWAEQJvguRpU2JxolmT9c78+I=";
  };

  configEcc = fetchurl {
    url = "https://id.eesti.ee/config.ecc";
    hash = "sha256-5a8ZSvCNgV/M3Vx/QubFPuq1YoUu+5aVmwz+jvv8KDg=";
  };

  configEcpub = fetchurl {
    url = "https://id.eesti.ee/config.ecpub";
    hash = "sha256-JgSdLTSsrWmzP7DdbrqRoj328rPBIo9e/BbimidqjDQ=";
  };
in

stdenv.mkDerivation rec {
  pname = "DigiDoc4";
  version = "4.11.1";

  src = fetchgit {
    url = "https://github.com/open-eid/DigiDoc4-Client.git";
    tag = "v${version}";
    fetchSubmodules = true;
    deepClone = true;
    hash = "sha256-k0uVZcZaxjSboaDKItZ2aocDb69JvvSpqG9UDOPt1m0=";
  };

  buildInputs = [
    flatbuffers
    libdigidocpp
    libxml2
    openldap
    opensc
    openssl
    pcsclite
    python3
    qt6.qtbase
    qt6.qtsvg
    qt6.qttools
    zlib
  ];

  nativeBuildInputs = [
    cmake
    gettext
    pkg-config
    qt6.wrapQtAppsHook
  ];

  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
      (makeDesktopItem {
        name = "qdigidoc4-desktop";
        desktopName = "DigiDoc4 Client";
        comment = meta.description;
        exec = "qdigidoc4 %u";
        categories = [ "Office" ];
        mimeTypes = [ "application/x-bdoc" "application/vnd.etsi.asic-e+zip" ];
      })
    ];


  postPatch = ''
    cp ${euLotl} client/eu-lotl.xml
    cp ${eeTsl} client/EE.xml
    cp ${configJson} common/config.json
    cp ${configEcc} common/config.ecc
    cp ${configEcpub} common/config.ecpub
    substituteInPlace client/QPKCS11.cpp \
      --replace-fail \
        '{ "opensc-pkcs11.so", {} },' \
        '{ "${opensc}/lib/opensc-pkcs11.so", {} },'
  '';

  meta = {
    description = "DigiDoc4 application for digital signing and encryption";
    homepage = "https://github.com/open-eid/DigiDoc4-Client";
    license = lib.licenses.lgpl21Only;
    platforms = lib.platforms.linux;
    maintainers = [ ];
  };
}
