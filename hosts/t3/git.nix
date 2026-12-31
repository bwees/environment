{ pkgs, ... }:

let
  # The Git Commit Signing public key. GitHub has it as a signing key and as an
  # authentication key.
  signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAuYih7LaCHvoa+3P6GjKtGpSWci/qX1OMjKRFk+TbIq";
in
{
  environment.etc.gitconfig = {
    replaceExisting = true;
    source = (pkgs.formats.gitIni { listsAsDuplicateKeys = true; }).generate "gitconfig" {
      user = {
        name = "Brandon Wees";
        email = "brandonwees@gmail.com";
        # ssh-keygen signs through the agent when the key is given as a public key.
        signingKey = "key::${signingKey}";
      };
      credential."https://github.com".helper = "!gh auth git-credential";
      gpg.format = "ssh";
      commit.gpgSign = true;
      tag.gpgSign = true;
      url = {
        "https://github.com/".insteadOf = [
          "git@github.com:"
          "ssh://git@github.com/"
        ];
        "https://gitlab.futo.org/".insteadOf = [
          "git@gitlab.futo.org:"
          "ssh://git@gitlab.futo.org/"
        ];
      };
    };
  };
}
