use zed_extension_api::{self as zed, Command, LanguageServerId, Result, Worktree};

/// MSL LSP 服务器二进制名称
const MSL_LSP_BINARY: &str = "msl-lsp-server";
/// GitHub 仓库
const MSL_LSP_REPO: &str = "limoncc/msl-lsp-server";

/// MSL LSP Zed 扩展
struct MslExtension {
    cached_binary_path: Option<String>,
}

impl MslExtension {
    /// 获取语言服务器二进制路径，优先从 PATH 查找，失败则从 GitHub Releases 下载
    fn language_server_binary_path(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &Worktree,
    ) -> Result<String> {
        // 1. 优先检查 PATH
        if let Some(path) = worktree.which(MSL_LSP_BINARY) {
            return Ok(path);
        }

        // 2. 使用缓存的路径
        if let Some(cached_path) = &self.cached_binary_path {
            if std::path::Path::new(cached_path).exists() {
                return Ok(cached_path.clone());
            }
        }

        // 3. 从 GitHub Releases 下载
        zed::set_language_server_installation_status(
            language_server_id,
            &zed::LanguageServerInstallationStatus::CheckingForUpdate,
        );

        let release = zed::latest_github_release(
            MSL_LSP_REPO,
            zed::GithubReleaseOptions {
                require_assets: true,
                pre_release: false,
            },
        )?;

        let (os, arch) = zed::current_platform();
        if os != zed::Os::Mac {
            return Err("仅支持 macOS 平台".to_string());
        }
        if arch != zed::Architecture::Aarch64 {
            return Err("仅支持 Apple Silicon (arm64) 架构".to_string());
        }
        let asset_name = "msl-lsp-server-aarch64-macos";

        let asset = release
            .assets
            .iter()
            .find(|a| a.name == asset_name)
            .ok_or_else(|| format!("未找到匹配的发布资源: {}", asset_name))?;

        let version_dir = format!("msl-lsp-server-{}", release.version);
        let binary_path = format!("{}/{}", version_dir, MSL_LSP_BINARY);

        if !std::path::Path::new(&binary_path).exists() {
            zed::set_language_server_installation_status(
                language_server_id,
                &zed::LanguageServerInstallationStatus::Downloading,
            );

            // 下载原始二进制文件
            zed::download_file(
                &asset.download_url,
                &binary_path,
                zed::DownloadedFileType::Uncompressed,
            )
            .map_err(|e| format!("下载语言服务器失败: {}", e))?;

            zed::make_file_executable(&binary_path)?;

            // 清理旧版本
            let entries =
                std::fs::read_dir(".").map_err(|e| format!("读取目录失败: {}", e))?;
            for entry in entries {
                let entry = entry.map_err(|e| format!("读取目录项失败: {}", e))?;
                if entry.file_name().to_str() != Some(&version_dir) {
                    std::fs::remove_dir_all(&entry.path()).ok();
                }
            }
        }

        self.cached_binary_path = Some(binary_path.clone());
        Ok(binary_path)
    }
}

impl zed::Extension for MslExtension {
    fn new() -> Self {
        Self {
            cached_binary_path: None,
        }
    }

    fn language_server_command(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &Worktree,
    ) -> Result<Command> {
        let server_path =
            self.language_server_binary_path(language_server_id, worktree)?;
        Ok(Command {
            command: server_path,
            args: vec![],
            env: Default::default(),
        })
    }
}

zed::register_extension!(MslExtension);

#[cfg(test)]
mod tests {
    use super::*;
    use zed_extension_api::Extension;

    #[test]
    fn test_binary_name() {
        assert_eq!(MSL_LSP_BINARY, "msl-lsp-server");
    }

    #[test]
    fn test_extension_can_create() {
        let _ext = <MslExtension as Extension>::new();
    }

    #[test]
    fn test_repo_constant() {
        assert_eq!(MSL_LSP_REPO, "limoncc/msl-lsp-server");
    }
}
