{ inputs, dotfilesRoot }:

{
  programs.agents = {
    enable = true;

    providers = {
      claude.enable = true;
      codex.enable = true;
      opencode.enable = true;
    };

    instructions = "${dotfilesRoot}/agents/AGENTS.md";

    skills.inputs = {
      mine = {
        path = "${dotfilesRoot}/skills";
        flatten = true;
      };
      matt = {
        path = inputs.mattpocock-skills;
        subdir = "skills";
        flatten = true;
      };
      golang = {
        path = inputs.samber-golang-skills;
        subdir = "skills";
        flatten = true;
      };
      vercel = {
        path = inputs.vercel-skills;
        subdir = "skills";
        flatten = true;
      };
    };
  };
}
