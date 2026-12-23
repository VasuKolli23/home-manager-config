{ inputs, ... }:
{
  imports = [ inputs.omp.homeManagerModules.default ];

  programs.omp = {
    enable = true;
    settings.modelRoles.default = "ollama/smtek/Qwen4-35B-A3B:IQ4_XS";
  };

  home.file.".omp/agent/models.yml".text = ''
    providers:
      ollama:
        baseUrl: "http://127.0.0.1:11434/v1"
        api: openai-completions
        auth: none
        discovery:
          type: ollama
        models:
          - id: smtek/Qwen4-35B-A3B:IQ4_XS
            name: smtek/Qwen4-35B-A3B:IQ4_XS
  '';
}
