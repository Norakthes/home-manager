# Claude Code inside nvim via claudecode.nvim. It speaks the same protocol as
# the VS Code extension: Claude sees your current file/selection, and its edits
# open as diffs in nvim that you accept or reject.
#
# Uses the native `claude` on PATH (~/.local/bin), not nixpkgs' claude-code,
# so it auto-updates like the CLI does.
{ ... }:
{
  programs.nixvim = {
    plugins.claudecode = {
      enable = true;
      settings.terminal = {
        provider = "native";
        split_side = "right";
        split_width_percentage = 0.4;
      };
    };
    dependencies.claude-code.enable = false;

    keymaps = [
      { mode = [ "n" "t" ]; key = "<C-,>"; action = "<cmd>ClaudeCode<CR>"; options.desc = "Claude: toggle"; }
      { mode = "n"; key = "<leader>ac"; action = "<cmd>ClaudeCode<CR>"; options.desc = "Claude: toggle"; }
      { mode = "n"; key = "<leader>af"; action = "<cmd>ClaudeCodeFocus<CR>"; options.desc = "Claude: focus"; }
      { mode = "n"; key = "<leader>ar"; action = "<cmd>ClaudeCode --resume<CR>"; options.desc = "Claude: resume session"; }
      { mode = "n"; key = "<leader>aC"; action = "<cmd>ClaudeCode --continue<CR>"; options.desc = "Claude: continue last"; }
      { mode = "n"; key = "<leader>am"; action = "<cmd>ClaudeCodeSelectModel<CR>"; options.desc = "Claude: pick model"; }
      { mode = "n"; key = "<leader>ab"; action = "<cmd>ClaudeCodeAdd %<CR>"; options.desc = "Claude: add this file"; }
      { mode = "v"; key = "<leader>as"; action = "<cmd>ClaudeCodeSend<CR>"; options.desc = "Claude: send selection"; }
      { mode = "n"; key = "<leader>aa"; action = "<cmd>ClaudeCodeDiffAccept<CR>"; options.desc = "Claude: accept diff"; }
      { mode = "n"; key = "<leader>ad"; action = "<cmd>ClaudeCodeDiffDeny<CR>"; options.desc = "Claude: reject diff"; }
    ];
  };
}
