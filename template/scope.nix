# The template scope, per TPL-0000. The template module of tabkit adds the lint-scope check and the templates output.
{ inputs, ... }:
{
  imports = [ inputs.tabkit.flakeModules.template ];

  tabkit.template = {
    extraVoice = [
      "github\\.com/tabmadi"
      "blueprints"
    ];
    description = "A language-agnostic base: community files, a pinned toolchain, git hooks, a quality gate, and the doc rules";
    welcomeText = ''
      # A new project

      1. Pin the template version of this copy: `just template-pin ${inputs.self.rev or "master"}`
      2. Follow `Starting a project` in `README.md`.
    '';
  };
}
