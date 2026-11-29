{
  config,
  inputs,
  lib,
  ...
}:

let
  matt = "${inputs.mattpocock-skills}/skills";
  golang = "${inputs.samber-golang-skills}/skills";
  vercel = "${inputs.vercel-skills}/skills";

  customNames = lib.attrNames (lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./.));
in
{
  options.apps.skills.enable = lib.mkEnableOption "agent skills";

  config.skills = lib.mkIf config.apps.skills.enable {
    custom = lib.genAttrs customNames (name: "skills/${name}");

    external = [
      "${matt}/engineering/ask-matt"
      "${matt}/engineering/code-review"
      "${matt}/engineering/codebase-design"
      "${matt}/engineering/diagnosing-bugs"
      "${matt}/engineering/domain-modeling"
      "${matt}/engineering/grill-with-docs"
      "${matt}/engineering/implement"
      "${matt}/engineering/improve-codebase-architecture"
      "${matt}/engineering/prototype"
      "${matt}/engineering/research"
      "${matt}/engineering/setup-matt-pocock-skills"
      "${matt}/engineering/tdd"
      "${matt}/engineering/to-spec"
      "${matt}/engineering/to-tickets"
      "${matt}/engineering/triage"
      "${matt}/engineering/wayfinder"
      "${matt}/productivity/grill-me"
      "${matt}/productivity/grilling"
      "${matt}/productivity/handoff"
      "${matt}/productivity/teach"
      "${matt}/in-progress/writing-beats"
      "${matt}/in-progress/writing-fragments"
      "${matt}/in-progress/writing-shape"
      "${matt}/misc/git-guardrails-claude-code"
      "${matt}/misc/migrate-to-shoehorn"
      "${matt}/misc/scaffold-exercises"
      "${matt}/misc/setup-pre-commit"

      "${vercel}/find-skills"
    ]
    ++ map (name: "${golang}/${name}") [
      "golang-benchmark"
      "golang-cli"
      "golang-code-style"
      "golang-concurrency"
      "golang-context"
      "golang-continuous-integration"
      "golang-data-structures"
      "golang-database"
      "golang-dependency-injection"
      "golang-dependency-management"
      "golang-design-patterns"
      "golang-documentation"
      "golang-error-handling"
      "golang-google-wire"
      "golang-gopls"
      "golang-graphql"
      "golang-grpc"
      "golang-how-to"
      "golang-lint"
      "golang-modernize"
      "golang-naming"
      "golang-observability"
      "golang-performance"
      "golang-pkg-go-dev"
      "golang-popular-libraries"
      "golang-project-layout"
      "golang-refactoring"
      "golang-safety"
      "golang-samber-do"
      "golang-samber-hot"
      "golang-samber-lo"
      "golang-samber-mo"
      "golang-samber-oops"
      "golang-samber-ro"
      "golang-samber-slog"
      "golang-security"
      "golang-spf13-cobra"
      "golang-spf13-viper"
      "golang-stay-updated"
      "golang-stretchr-testify"
      "golang-structs-interfaces"
      "golang-swagger"
      "golang-testing"
      "golang-troubleshooting"
      "golang-uber-dig"
      "golang-uber-fx"
    ];
  };
}
