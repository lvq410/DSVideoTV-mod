# DS Video TV Mod 项目

对群晖 DS Video Android TV 客户端的功能增强修改（群晖已停止维护此应用）。

**当前 Mod 版本：v1.0** | 基于原始版本：1.1.8-10085 (ww国际版)

## 修改内容

### Bugfix 1: 搜索页返回键修复
- 搜索页弹出输入法后按遥控器返回键，原版直接退出搜索页
- 修改为双击返回键退出（2秒内连按两次），单次按下由系统处理 IME 关闭
- 修改 `SearchActivity.smali` 和 `SearchGlobalActivity.smali`，添加 `onBackPressed()` + `mLastBackPressTime` 字段

### Bugfix 2: 播放进度同步修复
- 外部播放器未返回 position 时，不再错误标记为"看完"
- 统一所有外部播放器的进度读取逻辑，同时检查 `position`(MX Player) 和 `extra_position`(VLC)
- MX Player 自然播放完成时返回 `end_by=playback_completion`（无 position），检测此标志后用全时长标记为看完
- position <= 0 时跳过 setWatchStatus，避免用 0 覆盖已有进度

### Bugfix 3: 应用图标在所有应用中不可见
- 原版 Manifest 只声明了 `LEANBACK_LAUNCHER`，在非 Leanback 桌面（如小米电视）中不可见
- 添加 `LAUNCHER` category，兼容所有 Android TV 桌面

### Bugfix 4: 主页误退出
- 主页按一次返回键就直接退出应用
- 修改为双击返回退出，第一次按显示 Toast "再按一次退出"

### Feature 1: 外部播放器选择
- 设置 → 视频设置 → 外部播放器 → 7 个选项（自动 / MX Player Pro / MX Player Free / VLC / nPlayer / mpv / 系统默认）
- 选中后 description 显示当前播放器名
- 非"自动"时自动设为第三方播放器模式（兼容 `isForceOpenThirdPartyPlayer()`）
- 选中播放器未安装时自动回退到自动检测逻辑

### Feature 2: 随机推荐
- 视频库页面工具栏新增 shuffle 按钮（Search | Filter | Refresh | **Random**）
- 点击打开随机推荐页面，加载当前库视频后 shuffle 取前 20 条
- 页面顶部居中显示"随机推荐"标题
- 随机模式下禁用无限滚动加载更多

### Feature 3: 已观看视频保留进度条
- 原始设计中 watchRatio == 1.0（已观看）时进度条隐藏，和未看过的视频无法区分
- 修改后显示满宽蓝色进度条
- 修改 VideoCardPresenter、VideoDetailsLogoPresenter、FolderCardPresenter 中的 `< 1.0f` → `<= 1.0f`

### Feature 4: 自动续播
- 设置 → 视频设置 → 自动续播 开关，默认开启
- 开启后打开有进度的视频直接从上次位置继续播放，不弹确认框
- 修改 PlayControlHelper.askResumeWatchStatus()

### Feature 5: 默认值调整
- 视频转码默认改为关闭（enable_transcode: true → false）
- 标记未观看视频默认改为开启（display_unwatch_mark: false → true）

### Feature 6: 客户端自算观看比例
- VideoStation 服务端 watched_ratio 在 position/duration 很小时直接返回 0
- 修改 VideoV2Vo$Additional.getWatchRatio()：返回 0 时从 files[0].position / duration 自行计算

### Feature 7: 播放后进度即时更新
- 播放返回后进度条立即反映新进度，无需等待网络请求完成
- PlayControlHelper.setWatchStatus() 同步存储 fileId + ratio 到 Common 静态字段
- CustomVerticalGridFragment.onResume() 检查待更新标志，遍历 adapter 即时更新

### Feature 8: Tab 顺序调整
- Tab 顺序从「刚添加 → 最近观看 → ...」改为「**最近观看** → 刚添加 → ...」
- 适用于 movie/tvshow/home_video 类型的视频库

## 修改的文件（相对于 apktool-decompiled/）

### Smali 修改
- `smali/.../ui/SearchActivity.smali` — 双击返回退出搜索页
- `smali/.../ui/SearchGlobalActivity.smali` — 同上
- `smali/.../ui/MainActivity.smali` — 双击返回退出主页 + Toast
- `smali/.../PlayControlHelper.smali` — onActivityResult() 进度修复 + end_by 检测 + openThirdPartyPlayer() 播放器选择 + askResumeWatchStatus() 自动续播 + setWatchStatus() 即时更新
- `smali/.../GeneralConfig.smali` — 添加 getExternalPlayer()/setExternalPlayer()/getAutoResume()/setAutoResume()，修改 isForceOpenThirdPartyPlayer()，默认值调整
- `smali/.../Common.smali` — 添加进度即时更新信号静态字段
- `smali/.../ui/VideoSettingsActivity$VideoSettingFragment.smali` — 外部播放器 + 自动续播设置入口和 description
- `smali/.../ui/TabContainerFragment.smali` — setupToolBar() 添加随机推荐按钮 + setupTabs() Tab 顺序调整
- `smali/.../ui/FilterVideoGridFragment.smali` — 添加 mRandomMode 字段，onContentLoaded() shuffle，禁用 loadMore，随机推荐标题居中
- `smali/.../leanback/app/CustomVerticalGridFragment.smali` — onResume() 进度即时更新
- `smali/.../model/vo/VideoV2Vo$Additional.smali` — getWatchRatio() 客户端自算
- `smali/.../presenter/VideoCardPresenter.smali` — watchRatio == 1.0 显示满宽进度条
- `smali/.../presenter/VideoDetailsLogoPresenter.smali` — 同上
- `smali/.../presenter/FolderCardPresenter.smali` — 同上

### 新增文件
- `smali/.../ui/VideoSettingsActivity$ExternalPlayerSettingFragment.smali` — 播放器选择设置页
- `smali/.../ui/VideoSettingsActivity$AutoResumeSettingFragment.smali` — 自动续播设置页
- `smali/.../ui/TabContainerFragment$7.smali` — 随机推荐按钮点击监听器
- `res/drawable/icon_btn_shuffle.xml` — shuffle 图标（Material Design）

### 资源修改
- `AndroidManifest.xml` — 添加 LAUNCHER category + nPlayer/mpv 包查询
- `res/values/strings.xml` — 添加播放器名称和随机推荐字符串
- `res/values/ids.xml` — 添加 orb_random ID
- `res/layout/fragment_tab_container.xml` — 添加第 4 个 SearchOrbView

## 目录结构

```
DSVideoTV-mod/
├── AndroidTV-DSvideo.1.1.8-10085.ww.apk  # 原始 APK
├── DSVideoTV-1.1.8-10085-mod-v1.0.apk    # Mod APK
├── CLAUDE.md                              # 开发文档
├── README.md                              # 用户文档
├── java_src/                              # jadx 反编译参考源码
│   ├── resources/
│   └── sources/
└── apktool-decompiled/                    # apktool 反编译工作目录
```

## 本机环境

| 工具 | 路径 |
|------|------|
| JDK 17 | `D:\java\jdk-17.0.0.1` |
| apktool 2.11.0 | `D:\ProgramFiles\apktool\apktool.jar` |
| jadx 1.5.5 | `D:\ProgramFiles\jadx\bin\jadx.bat` |
| Android SDK | `%LOCALAPPDATA%\Android\Sdk` |
| 签名密钥 | 复用 DSVideo-mod 的 `dsvideo-sign.jks`（密码: dsvideo123, alias: dsvideo） |

## 构建流程

```bash
export JAVA_HOME=D:/java/jdk-17.0.0.1
export PATH=$JAVA_HOME/bin:$PATH
BUILDTOOLS=$LOCALAPPDATA/Android/Sdk/build-tools/34.0.0

# 1. 打包
java -jar D:/ProgramFiles/apktool/apktool.jar b apktool-decompiled -o mod-tmp.apk

# 2. zipalign（必须在签名前）
$BUILDTOOLS/zipalign -f -p 4 mod-tmp.apk mod-aligned.apk

# 3. 签名
$BUILDTOOLS/apksigner sign --ks ../DSVideo-mod/dsvideo-sign.jks \
  --ks-pass pass:dsvideo123 --key-pass pass:dsvideo123 --ks-key-alias dsvideo \
  --out DSVideoTV-1.1.8-10085-mod-v1.0.apk mod-aligned.apk

# 4. 安装（同签名可覆盖安装）
adb install -r DSVideoTV-1.1.8-10085-mod-v1.0.apk
```

## 踩坑经验

### APK 修改通用
- **LEANBACK_LAUNCHER vs LAUNCHER**：TV 版只声明 LEANBACK_LAUNCHER，在小米等非标 Android TV 桌面上不可见。需同时添加 LAUNCHER category
- **签名不兼容**：修改后签名与原版不同，首次安装必须先卸载。同 mod 签名后续可覆盖安装

### Smali 修改
- **VerifyError 寄存器越界**：`.locals 3` 时使用 `const-wide/16 v2, 0x3e8` 会占据 v2+v3，但 v3 不存在。改用 int 运算（`mul-int`）后再 `int-to-long` 避免 wide 寄存器
- **VerifyError 合并点类型冲突**：auto-resume 分支中 v0:v1 变为 long，goto 到 `:goto_0` 后与 dialog 路径的 object 类型冲突。在 goto 前用 `const/4 v0, 0x0` + `const/4 v1, 0x0` 重置类型
- **getStringExtra 参数个数**：`Intent.getStringExtra(String)` 只有 1 个参数，不像 `getIntExtra(String, int)` 有默认值参数。传 2 个参数会导致 `expected 3 registers, signature has 2` VerifyError
- **进度条条件修改**：`cmpg-float` + `if-gez` 对应 `< 1.0f`，改为 `if-gtz` 即对应 `<= 1.0f`

### 外部播放器行为差异
- **MX Player 自然播放完成**：返回 `end_by=playback_completion` + `decode_mode=1`，**不返回 position**。需检测 `end_by` 标志
- **MX Player 用户手动退出**：返回 `end_by=user` + `position=<ms>` + `duration=<ms>` + `decode_mode=1`
- **VLC**：中途退出返回 `extra_position=<ms>`（long），自然播放完成返回 `extra_position=<总时长>`

### TV 版架构特点
- **Tab 使用 Fragment replace**，不是 ViewPager，无 offscreenPageLimit 概念
- **进度更新通过 LocalBroadcast**（ACTION_UPDATE_VIEW），setWatchStatus 异步完成后广播
- **进度即时更新需要同步存储**：在 setWatchStatus() 中同步写 Common 静态字段，onResume 读取后即时更新 adapter，不等网络回调
- **SearchOrbView 新增 ID 需要 Resources.getIdentifier()**：apktool 重建时 R 类不会更新，新资源 ID 必须运行时动态查找
