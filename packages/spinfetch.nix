{ rustPlatform, lib, src }:

rustPlatform.buildRustPackage {
  pname = "spinfetch";
  version = "0.1.0";

  inherit src;

  # Cargo.lock лежит в репо — хэш зависимостей считать не нужно
  cargoLock.lockFile = "${src}/Cargo.lock";

  # Тесты могут лезть в /proc и окружение хоста — в песочнице сборки ни к чему
  doCheck = false;

  meta = {
    description = "Spinning raytraced 3D system fetch";
    mainProgram = "spinfetch";
    platforms = lib.platforms.linux;
  };
}
