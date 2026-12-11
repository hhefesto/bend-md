{
  description = "bend-md: Markdown in Bend: GitHub's (cmark-gfm), as cmark writes it, and CommonMark, as commonmark-hs writes it (with xpsOasis's safe mode); laws proved";

  inputs = {
    # the pinned Bend (2.0.39, with BendTT for --verdict), as mugen-app's
    bend-frp.url = "github:hhefesto/bend-frp";
    nixpkgs.follows = "bend-frp/nixpkgs";
    bend-text = { url = "github:hhefesto/bend-text"; inputs.bend-frp.follows = "bend-frp"; };
    # test/Oracle.bend reads its cases with bend-json
    bend-json = { url = "github:hhefesto/bend-json"; inputs.bend-frp.follows = "bend-frp"; };
  };

  outputs = inputs@{ self, nixpkgs, bend-frp, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      lib = pkgs.lib;
      bend = bend-frp.packages.${system}.bend;
      # the libraries this one imports (../bend-NAME/), put beside it
      deps = [ "text" "json" ];
      modules = [ "Md" "Cm" "Ent" ];
      # what the hub's package holds beside hub/Package.bend and the LICENSE
      hubFiles = modules ++ [ "PROOF" "PROPOSED" ];
      # the hub's bend-text, which the package's Md.bend and Cm.bend import
      # instead of ../bend-text/ (bend-text's own hub package, as published)
      textHub = { version = "1.1.0.0"; hash = "0x94b1bbc26dd43f84f84a73c8f8594930"; };
      # modules over foreign (C) effects: the check names those defs, and
      # nothing else may fail
      foreign = [  ];
      # run `script` in a writable copy of the source, its libraries beside it
      inSource = name: tools: script:
        pkgs.runCommand "bend-md-${name}" { nativeBuildInputs = [ bend ] ++ tools; } ''
          export HOME=$TMPDIR BEND_NO_TELEMETRY=1
          mkdir w
          cp -r ${self} w/bend-md
          ${lib.concatMapStrings (x: "cp -r ${inputs."bend-${x}"} w/bend-${x}\n") deps}
          chmod -R u+w w
          cd w/bend-md
          ${script}
          touch $out
        '';
    in {
      # the source, to put beside a Bend program as bend-md/
      packages.${system} = {
        default = pkgs.runCommand "bend-md" { } ''
          cp -r ${self} $out
          chmod u+w $out
          rm -f $out/flake.nix $out/flake.lock
        '';
        # the package for the Bend hub, as `bend Package.bend --publish
        # hhefesto-markdown@VERSION` takes it: hub/Package.bend (it imports
        # every module) beside the modules, their laws and proofs, and the
        # LICENSE; Md.bend importing the hub's bend-text
        hub = pkgs.runCommand "bend-md-hub" { } ''
          mkdir $out
          cp ${self}/hub/Package.bend ${self}/LICENSE $out/
          cp ${lib.concatMapStringsSep " " (f: "${self}/${f}.bend") hubFiles} $out/
          chmod u+w $out/Md.bend $out/Cm.bend
          sed -i 's|^import \.\./bend-text/Text\.bend as X$|import hhefesto-text@${textHub.version}/Text.bend as X|' $out/Md.bend $out/Cm.bend
          for f in Md Cm; do grep -qx 'import hhefesto-text@${textHub.version}/Text.bend as X' $out/$f.bend; done
        '';
      };

      checks.${system} = {
        # the hub's package checks as it will be published, alone (a
        # BEND_LIB holding only the hub's bend-text): its entry and all it
        # imports, under --verdict; and it holds those files and no others
        hub = pkgs.runCommand "bend-md-hub-check" { nativeBuildInputs = [ bend ]; } ''
          export HOME=$TMPDIR BEND_NO_TELEMETRY=1 BEND_LIB=$TMPDIR/lib
          mkdir -p $BEND_LIB/names
          cp -r ${inputs.bend-text.packages.${system}.hub} $BEND_LIB/${textHub.hash}
          printf %s ${textHub.hash} > $BEND_LIB/names/hhefesto-text@${textHub.version}
          cp -r ${self.packages.${system}.hub} w
          chmod -R u+w w
          cd w
          bend Package.bend --verdict 2>&1 | tee ../log
          grep -qx 'ALL PROOFS CHECK' ../log
          find . -type f | sort | tee ../files
          test "$(wc -l < ../files)" = ${toString (2 + builtins.length hubFiles)}
          cp ../log $out
        '';
        # Cm against commonmark-hs (xpsOasis's backend): every case the same
        commonmark = inSource "commonmark" [ pkgs.clang ] ''
          bend test/Oracle.bend -o oracle
          ./oracle test/cases.jsonl test/want.jsonl | tee oracle.log
          grep -qx '706 same, 0 differ' oracle.log
        '';
        # its laws, proved, rechecked by the BendTT kernel
        proofs = inSource "proofs" [ ] ''
          bend PROOF.bend --verdict 2>&1 | tee proof.log
          grep -qx 'ALL PROOFS CHECK' proof.log
        '';
        # each mistake in probe/mutants/ caught by the laws
        mutants = inSource "mutants" [ pkgs.bash pkgs.patch ] ''
          bash ./mutants.sh
        '';
        modules = inSource "modules" [ ] (lib.concatMapStrings (m: ''
          echo "== ${m}"
          bend ${m}.bend --check-only 2>&1 | tee m.log
          grep -q 'ALL PROOFS CHECK' m.log
        '') modules + lib.concatMapStrings (m: ''
          echo "== ${m} (foreign effects)"
          bend ${m}.bend --check-only 2>&1 | tee m.log || true
          grep -q '^defs that depend on foreign effects: ' m.log
          ! grep -v -e '^SOME PROOFS FAIL$' -e '^Error: [0-9]* defs\? rel[a-z]* on unsafe or foreign code:$' \
            -e '^defs that depend on foreign effects: ' m.log
        '') foreign);
      };
    };
}
