# CLAUDE.md

本文件为 Claude Code（claude.ai/code）在此仓库中工作时提供指导。

## 常用命令

- **格式化**：`nix fmt`
- **求值与空跑构建**：`nixos-rebuild dry-build --flake .#magicbook`
- **仅构建不切换**：`nixos-rebuild build --flake .#magicbook --no-link`
- **更新 flake inputs**：`nix flake update`（或 `nix flake update <input>`）

新建 `.nix` 文件后需先执行 `git add` 再求值或构建——Nix flake 会忽略未追踪文件。

## 架构

单主机（`magicbook`，`x86_64-linux`）、单用户（`mx`）的 NixOS flake，追踪 `nixos-unstable`。Home Manager 作为 NixOS 模块集成（`useGlobalPkgs = true`、`useUserPackages = true`），无独立 `homeConfigurations` 输出，系统与用户配置统一通过 `nixos-rebuild` 构建。

配置按两条并行目录树组织，功能模块采用显式按需启用：

- **系统层（`modules/`），由 `hosts/magicbook/default.nix` 装配**：`core/` 与 `desktop/` 通过 `default.nix` 整体导入；`features/` 下的模块逐个显式导入。未导入的 `features/` 文件是有意保留的备选配置，不要当作无用代码删除。
- **用户层（`home/`），由 `users/mx/home.nix` 装配**：结构同上（整体导入 `core/`、`desktop/`，显式按需导入 `features/`）。同名功能可能同时存在系统层与用户层配对模块，修改时需两处对照检查。
- **本地包（`pkgs/`）**：在使用处直接通过 `pkgs.callPackage` 实例化，不通过 overlay 或 flake `packages` 输出暴露。

## 约定

- **Niri 使用 `niri-nix`（而非 `niri-flake`）**：在系统层（`modules/desktop/niri.nix`）和用户层（`home/desktop/niri/`）同时配置，部分用户功能模块也会向 `wayland.windowManager.niri.settings.binds` 合并快捷键。
- **开发运行时与 LSP 按需隔离**：编码工具依赖与语言服务器隔离在 `home/features/coding.nix`（wrapper、编辑器 `extraPackages` / `fhsWithPackages`）中，不污染全局 `home.packages`。
