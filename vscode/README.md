# VS Code & Antigravity IDE Dotfiles (NixOS)

Gói cấu hình dùng chung cho **VS Code** và **Antigravity IDE** qua **GNU Stow** trong `~/.dotfiles`.

## Cấu trúc đồng bộ

- **Editor Settings, Keybindings & Snippets (`vscode`):**
  - Nguồn chuẩn: `.config/Code/User/{settings.json,keybindings.json,snippets}`
  - Tự động liên kết sang `.config/Antigravity IDE/User/` để cả 2 IDE dùng chung 1 file duy nhất.
- **Antigravity Global Rules & MCP (`antigravity`):**
  - `.gemini/GEMINI.md` và `.gemini/config/mcp_config.json` (dùng chung cho cả Antigravity trên VS Code, Antigravity IDE và `agy` CLI).
  - Các phiên làm việc / hội thoại (`~/.gemini/antigravity/conversations`) đã mặc định dùng chung backend `agy --hub --app_data_dir=antigravity`.
- **Script tiện ích:** `.local/bin/sync-vscode-agy`

## Cách sử dụng

### 1. Thiết lập lại symlink (trên máy hiện tại hoặc máy NixOS mới)

```bash
~/.dotfiles/vscode/.local/bin/sync-vscode-agy --stow-only
```
*(Hoặc chạy thủ công: `mkdir -p ~/.config/Code/User ~/.config/"Antigravity IDE"/User ~/.gemini/config ~/.local/bin && stow -d ~/.dotfiles -t ~ vscode antigravity`)*

### 2. Đồng bộ cả cấu hình lẫn danh sách Extensions từ VS Code sang Antigravity IDE

```bash
sync-vscode-agy
```
Lệnh này sẽ lưu danh sách extensions của VS Code vào `vscode/extensions.txt` và tự động cài các extensions còn thiếu (đã lọc bỏ các gói xung đột như `google.google-antigravity` hoặc `vscode-pylance`) sang `antigravity-ide`.
