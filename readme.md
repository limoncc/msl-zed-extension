# 前提条件:安装语言服务器(Prerequisite: Install language server)

验证环境：

```bash
# 检查 Xcode CLT
xcode-select -p

# 检查 Metal 编译器
xcrun -sdk macosx metal --version

# 检查 GPU 和 Metal 版本
system_profiler SPDisplaysDataType | grep -i metal

# 检查 SDK 中是否有 MetalPerformancePrimitives (Metal 4.0+)
xcrun --sdk macosx --show-sdk-path | xargs -I{} find {}/System/Library/Frameworks -name "MetalPerformancePrimitives*" 2>/dev/null
```

源码编译安装

```shell
git clone https://github.com/limoncc/msl-lsp-server.git
cd msl-lsp-server
cargo build --release
cp ./target/release/msl-lsp-server /usr/local/bin/msl-lsp-server
chmod +x /usr/local/bin/msl-lsp-server
/usr/local/bin/msl-lsp-server --version
```

下载安装

```shell
# 下载
wget https://github.com/limoncc/msl-lsp-server/releases/download/v0.1.1/msl-lsp-server-aarch64-macos
cp msl-lsp-server-aarch64-macos /usr/local/bin/msl-lsp-server
chmod +x /usr/local/bin/msl-lsp-server
/usr/local/bin/msl-lsp-server --version
```

# 如何安装zed插件(How to install Zed plugins)

开发模式(dev model)

```shell
git clone https://github.com/limoncc/msl-zed-extension.git
cargo build --target wasm32-wasip2 --release
```

打开zed,然后cmd+shift+x，然后点击Install Dev Extension，选择 msl-zed-extension
目录，就安装好了。（Open Zed, then press Cmd+Shift+X, click 'Install Dev
Extension', select the 'msl-zed-extension' directory, and it's installed.）

在线模式(online model)

在市场中搜索安装即可(Just search and install it in the marketplace.)