with import ./config.nix;

{ lockFifo }:

mkDerivation {
  name = "gc-scratch-outputs";
  inherit lockFifo;
  buildCommand = ''
    mkdir $out
    if [[ -p $lockFifo ]]; then
      echo started > $lockFifo
      cat $lockFifo
    fi
    echo hello > $out/hello
  '';
}
