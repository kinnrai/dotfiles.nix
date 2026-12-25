# TODO: Remove once the fix reaches nixpkgs-unstable.
# https://github.com/NixOS/nixpkgs/pull/607248
_final: prev: {
  npm-lockfile-fix = prev.npm-lockfile-fix.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace setup.py \
        --replace-fail 'version="0.1.0"' 'version="${old.version}"'
    '';
  });
}
