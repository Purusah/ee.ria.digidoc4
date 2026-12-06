{
  lib,
  stdenv,
  fetchFromGitHub,

  cmake,
  libtool,
  libxml2,
  minizip,
  openssl,
  pkg-config,
  xmlsec,
  zlib,
}:

stdenv.mkDerivation rec {
  pname = "libdigidocpp";
  version = "4.5.0";

  src = fetchFromGitHub {
    owner = "open-eid";
    repo = "libdigidocpp";
    tag = "v${version}";
    hash = "sha256-/RCRYF3G7/0J6oHT4mfapI4tlYLdWlQ2HTVqJGuDm3A=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    libtool
    libxml2
    minizip
    openssl
    xmlsec
    zlib
  ];

  cmakeFlags = [
    "-DBUILD_SHARED_LIBS=ON"
  ];

  meta = {
    name = "libdigidocpp";
    description = "Library for creating and verifying digitally signed documents";
    homepage = "https://github.com/open-eid/libdigidocpp";
    license = lib.licenses.lgpl21Only;
    platforms = lib.platforms.linux;
  };
}
