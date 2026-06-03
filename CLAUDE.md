# DS Video TV Mod 项目

对群晖 DS Video Android TV 客户端的功能增强修改（群晖已停止维护此应用）。

**当前 Mod 版本：v1.2.2** | 基于原始版本：1.1.8-10085 (ww国际版)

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
- 侧边栏收起时按返回键先展开侧边栏，而非触发退出

### Bugfix 5: 进程死亡后恢复
- 长时间使用外部播放器时，Android 系统可能因内存压力杀掉 DS Video 后台进程
- 原版 `PlayControlHelper.getInstance()` 在进程重建后检测到 null 会强制跳转主页
- 修改为返回 null 让各 Activity 自行恢复；PlaybackOverlayFragment 检测 null 后设 `mProcessDiedRecovery` 标志返回早退
- PlaybackOverlayFragment 的 onStart/onResume/onStop 均添加恢复模式守卫：onStart 跳过广播注册、onResume try-catch 保护 super 并跳过 setBindFragment、onStop 跳过 PlayControlHelper 和 mGlue 操作
- PlaybackOverlayActivity.onActivityResult() 在 Activity 层拦截外部播放器结果：读取进度 → 写入 Common 字段（即时 UI）→ 保存 recovery_position_ms 到 SharedPreferences → finish
- VideoDetailsFragment$2.onGetVideoInfo() 回调末尾检查 recovery_position_ms，调用 setWatchStatus 同步到 NAS
- PlaybackOverlayFragment.onDestroy() 添加 null 检查防止连锁 NPE
- 4 个 Fragment 的 `FragmentHost.showTitleView()` 添加 null 检查防止进程重建时 NPE

### Feature 11: 外部播放器保活
- 启动外部播放器时创建前台服务 `PlaybackKeepAliveService`，提升进程优先级防止系统杀掉后台进程
- 外部播放器返回后（onActivityResult）自动停止服务
- PlaybackOverlayActivity.onDestroy() 作为安全网确保服务停止
- 低优先级通知，TV 上几乎不可见
- AndroidManifest 添加 FOREGROUND_SERVICE + FOREGROUND_SERVICE_MEDIA_PLAYBACK 权限

### Feature 12: 进程死亡后进度持久化
- 启动外部播放器前，将 fileId 和 durationMs 保存到 SharedPreferences
- 即使进程被杀，外部播放器返回时仍能通过 PlaybackOverlayActivity.onActivityResult() 拦截进度数据
- 进度即时写入 Common 静态字段（UI 即时更新）
- VideoDetailsFragment 加载视频信息后从 SharedPreferences 读取 recovery_position_ms，调用 setWatchStatus 同步到 NAS
- 正常路径（进程未被杀）在 onActivityResult 末尾清除 SharedPreferences 数据

### Bugfix 6 (v1.2.1): 自动播放下一集时进度被覆盖
- 倒计时自动播放下一集时，`MediaSessionCallback.onPlayFromMediaId` 调用 `setWatchStatus(currentPosition, listener)`
- 外部播放器场景下内部 `mPlayer` 为 null，`getCurrentPosition()` 返回 0
- 这个 setWatchStatus(0) 会 abort `PlayControlHelper.onActivityResult` 中刚发起的正确进度任务，并用 0 覆盖 NAS 上的进度
- 修复：`onPlayFromMediaId` 中检测 `currentPosition <= 0` 时跳过 setWatchStatus，直接调 listener 完成下一集切换

### Bugfix 7 (v1.2.1): VLC 播放器进度判断错误
- 原版 `PlaybackOverlayFragment.onActivityResult` 用 `getIntExtra("position", -1)` 判断是否看完
- VLC 不设置 "position"（用 "extra_position"），所以返回 -1，而 `isVideoWatchToEnd(-1)` 返回 true
- 导致 VLC 只看了开头就退出也会显示自动播放下一集倒计时
- 修复：用 `Common.sUpdatedRatio >= 0.95` 替代 `isVideoWatchToEnd(getIntExtra)`（综合了 position/extra_position/end_by 三个来源）
- 配套在 `PlayControlHelper.onActivityResult` 入口重置 `Common.sUpdatedRatio = 0`，避免旧值干扰

### Bugfix 8 (v1.2.1): 自动播放过的集"最近播放"蓝点遮挡"未观看"黄点
- 剧集卡片有一个"最近播放"蓝点指示器（`isLastWatchedVideoInTVShow`）
- 原版 `setLastWatchIcon` 在显示蓝点时强制隐藏 unwatched 黄点
- 自动播放后 ep 10 是"最近播放"→ 蓝点遮挡 → 标记为未观看后黄点仍不显示
- 修复：`VideoCardPresenter.setLastWatchIcon` 中，视频已被标记为未观看（`isUnWatched()` 为 true）时跳过蓝点显示逻辑

### Feature 13 (v1.2.1): "标记为已观看/未观看"按钮文案对部分观看的集生效
- 原版 `VideoItem.isWatched()` 仅在 `ratio == 1.0` 时返回 true
- 部分观看的集（包括自动播放过的下一集）按钮始终显示"标记为已观看"，无法回到未观看状态
- 修改：`isWatched()` 阈值改为 `ratio > 0`（任何进度都算"已观看"）
- 按钮文案和点击行为都正确反映"是否有过播放"

### Feature 14 (v1.2.1): 自动播放后回剧集列表自动聚焦到对应集
- 原版剧集列表焦点停留在用户最初点击的集，不会跟随自动播放
- 修改：`MediaSessionCallback$1.onWatchStatusSet` 中自动播放切换 episode 时保存 `Common.sLastAutoPlayedVideoId`
- `TVShowDetailsFragment.onResume()` 检测此字段，遍历 `mAdapter` 找到匹配 episode 的行和列
- 调用 `getRowsFragment().setSelectedPosition(rowIdx, true, SelectItemViewHolderTask(itemIdx))` 切换焦点
- 字段使用后立即清除，避免重复触发

### Feature 15 (v1.2.2): 外部播放器显示视频标题
- 启动外部播放器时通过 `putExtra("title", ...)` 传递视频标题，播放器显示标题而非 NAS 流媒体 URL
- 电影/家庭视频：直接使用 `VideoItem.getTitle()`（如 "Inception"）
- 剧集：格式为 `ShowName-S01E03-EpisodeTitle`（如 "Breaking Bad-S02E05-Breakage"）
- season/episode 用 2 位零填充；season=0 时省略 S 部分，episode=0 时省略 E 部分
- tagline（集标题）为空时省略末尾部分
- 通过 `PlayControlHelper.buildExternalPlayerTitle(VideoItem)` 静态方法构建
- 注入点在 intent `setDataAndType` 之后、任何播放器分支之前，所有路径（SwissComm VLC、MOD 指定播放器、自动检测）共用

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

### Feature 9: 主页排序
- 设置 → 视频设置 → 主页排序 → 最近添加（默认） / 最近观看
- 最近观看模式：每行视频按 `sort_by=watched` 排序，库行按各库最近观看时间排序
- 库行排序通过 `LibraryWatchTimeHelper` 并行查询每个库的最近观看时间
- movie/home_video：直接取 `last_watched` 字段
- tvshow：取 `sort_by=watched` 排第一的剧 → 查其所有集 → 取 max `last_watched`（因 TVShow 合集级别不跟踪观看时间）
- 切换设置后回到主页自动刷新

### Feature 10: 崩溃日志
- 设置 → 视频设置 → 崩溃日志 → ON/OFF 开关 + 崩溃模拟 + 清理日志（显示文件大小）
- 日志写入 `/sdcard/Android/data/com.synology.dsvideo/files/crash_log.txt`（app 专属外部存储，不需要权限）
- 通过 `adb shell cat` 可读取
- CrashLogger 实现 `Thread.UncaughtExceptionHandler`，在 App.onCreate() 中初始化

## 修改的文件（相对于 apktool-decompiled/）

### Smali 修改
- `smali/.../ui/SearchActivity.smali` — 双击返回退出搜索页
- `smali/.../ui/SearchGlobalActivity.smali` — 同上
- `smali/.../ui/MainActivity.smali` — 双击返回退出主页 + Toast + 侧边栏展开
- `smali/.../PlayControlHelper.smali` — onActivityResult() 进度修复 + end_by 检测 + sUpdatedRatio 重置 + openThirdPartyPlayer() 播放器选择 + title 传递 + 播放上下文 SP 保存 + 保活服务启停 + askResumeWatchStatus() 自动续播 + setWatchStatus() 即时更新 + getInstance() 进程死亡处理 + onActivityResult() SP 清除 + buildExternalPlayerTitle() 标题构建
- `smali/.../GeneralConfig.smali` — 添加 getExternalPlayer()/setExternalPlayer()/getAutoResume()/setAutoResume()/getHomePageSort()/setHomePageSort()/isCrashLogEnabled()/setCrashLogEnabled()，修改 isForceOpenThirdPartyPlayer()，默认值调整
- `smali/.../Common.smali` — 添加进度即时更新信号静态字段 + 主页排序变更标志 + sLastAutoPlayedVideoId
- `smali/.../App.smali` — onCreate() 初始化 CrashLogger
- `smali/.../model/VideoItem.smali` — isWatched() 阈值改为 ratio > 0
- `smali/.../ui/VideoSettingsActivity$VideoSettingFragment.smali` — 外部播放器 + 自动续播 + 崩溃日志 + 主页排序设置入口和 description
- `smali/.../ui/TabContainerFragment.smali` — setupToolBar() 添加随机推荐按钮 + setupTabs() Tab 顺序调整 + showTitleView null 检查
- `smali/.../ui/FilterVideoGridFragment.smali` — 添加 mRandomMode 字段，onContentLoaded() shuffle，禁用 loadMore，随机推荐标题居中
- `smali/.../ui/PlaybackOverlayFragment.smali` — onCreate() PlayControlHelper null 检查 + mProcessDiedRecovery 标志 + onStart/onResume/onStop 恢复模式守卫 + onDestroy() null 检查 + onActivityResult() 用 Common.sUpdatedRatio 判断看完
- `smali/.../ui/PlaybackOverlayActivity.smali` — onActivityResult() 进程死亡恢复拦截 + onDestroy() 保活服务安全网
- `smali/.../ui/PlaybackOverlayFragment$MediaSessionCallback.smali` — onPlayFromMediaId() 跳过 currentPosition<=0 的 setWatchStatus
- `smali/.../ui/PlaybackOverlayFragment$MediaSessionCallback$1.smali` — onWatchStatusSet() 保存 sLastAutoPlayedVideoId
- `smali/.../ui/HomePageRowsFragment.smali` — onResume() 排序变更后刷新
- `smali/.../ui/HomePageRowsFragment$6.smali` — doNetworkAction() 最近观看模式并行排序
- `smali/.../ui/VideoDetailsFragment$2.smali` — onGetVideoInfo() 末尾进程死亡后 NAS 进度恢复
- `smali/.../ui/TVShowDetailsFragment.smali` — onResume() 自动播放后切换剧集焦点
- `smali/.../ui/SettingsGirdFragment.smali` — showTitleView null 检查
- `smali/.../ui/HomePageRowsFragment.smali` — showTitleView null 检查
- `smali/.../ui/CollectionGirdFragment.smali` — showTitleView null 检查
- `smali/.../leanback/app/CustomVerticalGridFragment.smali` — onResume() 进度即时更新
- `smali/.../model/vo/VideoV2Vo$Additional.smali` — getWatchRatio() 客户端自算
- `smali/.../net/WebApiConnectionManager.smali` — getHomePageVideos() 根据主页排序设置切换 category
- `smali/.../presenter/VideoCardPresenter.smali` — watchRatio == 1.0 显示满宽进度条 + setLastWatchIcon 未观看时跳过蓝点
- `smali/.../presenter/VideoDetailsLogoPresenter.smali` — 同上
- `smali/.../presenter/FolderCardPresenter.smali` — 同上

### 新增文件
- `smali/.../ui/VideoSettingsActivity$ExternalPlayerSettingFragment.smali` — 播放器选择设置页
- `smali/.../ui/VideoSettingsActivity$AutoResumeSettingFragment.smali` — 自动续播设置页
- `smali/.../ui/VideoSettingsActivity$CrashLogSettingFragment.smali` — 崩溃日志设置页（ON/OFF + 崩溃模拟 + 清理日志）
- `smali/.../ui/VideoSettingsActivity$HomePageSortSettingFragment.smali` — 主页排序设置页
- `smali/.../ui/TabContainerFragment$7.smali` — 随机推荐按钮点击监听器
- `smali/.../CrashLogger.smali` — 未捕获异常日志持久化
- `smali/.../PlaybackKeepAliveService.smali` — 前台服务保活（外部播放器播放期间）
- `smali/.../LibraryWatchTimeHelper.smali` + `$1.smali` + `$2.smali` — 并行获取库最近观看时间 + 排序
- `res/drawable/icon_btn_shuffle.xml` — shuffle 图标（Material Design）

### 资源修改
- `AndroidManifest.xml` — 添加 LAUNCHER category + nPlayer/mpv 包查询 + FOREGROUND_SERVICE 权限 + PlaybackKeepAliveService 声明
- `res/values/strings.xml` — 添加播放器名称和随机推荐字符串
- `res/values/ids.xml` — 添加 orb_random ID
- `res/layout/fragment_tab_container.xml` — 添加第 4 个 SearchOrbView

## 目录结构

```
DSVideoTV-mod/
├── AndroidTV-DSvideo.1.1.8-10085.ww.apk  # 原始 APK
├── DSVideoTV-1.1.8-10085-mod-v1.2.2.apk    # Mod APK
├── CLAUDE.md                              # 开发文档
├── README.md                              # 用户文档
├── helper-src/                            # Java helper 源码
│   ├── LibraryWatchTimeHelper.java
│   ├── PlaybackKeepAliveService.java
│   └── stubs/                             # 编译用 stub 类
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
  --out DSVideoTV-1.1.8-10085-mod-v1.2.2.apk mod-aligned.apk

# 4. 安装（同签名可覆盖安装）
adb install -r DSVideoTV-1.1.8-10085-mod-v1.2.2.apk
```

## Java Helper 编译流程

### LibraryWatchTimeHelper（使用项目 stubs）

```bash
cd helper-src
# 1. 编译
javac -Xlint:none -encoding UTF-8 -source 8 -target 8 -cp stubs -d classes LibraryWatchTimeHelper.java

# 2. dex（只选 helper 类，不含 stubs）
d8 --min-api 21 --output dex/ classes/com/synology/dsvideo/LibraryWatchTimeHelper.class \
  classes/com/synology/dsvideo/LibraryWatchTimeHelper\$1.class \
  classes/com/synology/dsvideo/LibraryWatchTimeHelper\$2.class

# 3. dex → smali
cd dex && jar cf helper.apk classes.dex && apktool d helper.apk -o helper-smali -f
# 4. 复制 smali 到 apktool-decompiled/smali/com/synology/dsvideo/
```

### PlaybackKeepAliveService（使用 Android SDK android.jar）

```bash
cd helper-src
# 1. 编译（需要 Android 框架类）
javac -Xlint:none -encoding UTF-8 -source 8 -target 8 \
  -cp "$LOCALAPPDATA/Android/Sdk/platforms/android-34/android.jar" \
  -d classes PlaybackKeepAliveService.java

# 2. dex
d8.bat --min-api 21 --output dex/ classes/com/synology/dsvideo/PlaybackKeepAliveService.class

# 3. dex → smali
cd dex && jar cf keepalive.apk classes.dex && apktool d keepalive.apk -o keepalive-smali -f
# 4. 复制 smali 到 apktool-decompiled/smali/com/synology/dsvideo/
```

## 踩坑经验

### APK 修改通用
- **LEANBACK_LAUNCHER vs LAUNCHER**：TV 版只声明 LEANBACK_LAUNCHER，在小米等非标 Android TV 桌面上不可见。需同时添加 LAUNCHER category
- **签名不兼容**：修改后签名与原版不同，首次安装必须先卸载。同 mod 签名后续可覆盖安装

### Smali 修改
- **VerifyError 寄存器越界**：`.locals 3` 时使用 `const-wide/16 v2, 0x3e8` 会占据 v2+v3，但 v3 不存在。改用 int 运算（`mul-int`）后再 `int-to-long` 避免 wide 寄存器
- **VerifyError 合并点类型冲突**：auto-resume 分支中 v0:v1 变为 long，goto 到 `:goto_0` 后与 dialog 路径的 object 类型冲突。在 goto 前用 `const/4 v0, 0x0` + `const/4 v1, 0x0` 重置类型
- **VerifyError if 分支两侧类型不一致**：`if-ne v3, v4` 的 true/false 两条路径到达同一合并点时，所有寄存器类型必须一致。false 分支如果改了 v4 的类型（如从 int 变为 string），true 分支的 v4 也必须在合并点前重置为相同类型
- **move-result-wide 寄存器越界**：`move-result-wide p0` 在只有 p0（this）的方法中会越界（需要 p0+p1），改用 v 寄存器并增加 `.locals`
- **getStringExtra 参数个数**：`Intent.getStringExtra(String)` 只有 1 个参数，不像 `getIntExtra(String, int)` 有默认值参数。传 2 个参数会导致 `expected 3 registers, signature has 2` VerifyError
- **进度条条件修改**：`cmpg-float` + `if-gez` 对应 `< 1.0f`，改为 `if-gtz` 即对应 `<= 1.0f`
- **复杂逻辑用 Java helper**：寄存器受限时，将复杂逻辑写成 Java helper 类，编译为 smali 后注入。比直接写 smali 更可靠

### 外部播放器行为差异
- **MX Player 自然播放完成**：返回 `end_by=playback_completion` + `decode_mode=1`，**不返回 position**。需检测 `end_by` 标志
- **MX Player 用户手动退出**：返回 `end_by=user` + `position=<ms>` + `duration=<ms>` + `decode_mode=1`
- **VLC**：中途退出返回 `extra_position=<ms>`（long），自然播放完成返回 `extra_position=<总时长>`

### TV 版架构特点
- **Tab 使用 Fragment replace**，不是 ViewPager，无 offscreenPageLimit 概念
- **进度更新通过 LocalBroadcast**（ACTION_UPDATE_VIEW），setWatchStatus 异步完成后广播
- **进度即时更新需要同步存储**：在 setWatchStatus() 中同步写 Common 静态字段，onResume 读取后即时更新 adapter，不等网络回调
- **SearchOrbView 新增 ID 需要 Resources.getIdentifier()**：apktool 重建时 R 类不会更新，新资源 ID 必须运行时动态查找
- **BrowseSupportFragment 侧边栏**：`isShowingHeaders()` 判断侧边栏是否展开，`startHeadersTransition(true)` 展开侧边栏
- **进程死亡后 PlayControlHelper 单例为 null**：所有使用 getInstance() 的地方都需要 null 检查
- **Fragment 进程重建时 FragmentHost 可能为 null**：`getMainFragmentAdapter().getFragmentHost()` 在进程重建时可能返回 null，需要检查

### Synology VideoStation API
- **TVShow 合集没有 last_watched**：`SYNO.VideoStation.TVShow` 的 list 方法返回的合集级别没有 `last_watched` 字段，`watched_ratio` 也始终为 0。`sort_by=watched` 排序有效但无法获取时间戳
- **TVShowEpisode 需要 tvshow_id**：不能跨剧集查所有集，必须先确定 tvshow_id
- **list_library 不支持 policy=recently_watched**：`SYNO.VideoStation.AcrossLibrary` 的 `list_library` 方法只支持 `policy=recently_added`，`recently_watched` 返回 error 120
- **获取 tvshow 库最近观看时间的正确流程**：先取 `sort_by=watched` 的第一个 tvshow → 用其 id 查 episodes → 遍历取 max `last_watched`

### 崩溃日志
- **getExternalFilesDir() 不需要权限**：`/sdcard/Android/data/<pkg>/files/` 是 app 专属外部存储，无需 WRITE_EXTERNAL_STORAGE 权限
- **getFilesDir() 内部存储无法通过 adb 读取**：非 debuggable 的 app 内部存储对 adb shell 不可访问
- **CrashLogger 要在 App.onCreate() 最早期初始化**：确保所有后续崩溃都能被捕获

### 进程死亡恢复与前台服务
- **App.instance 是 private 字段**：从其他类（含同包）直接 `sget-object App.instance` 会抛 IllegalAccessError。应使用各类已有的 Context 引用（如 PlayControlHelper.mContext、Fragment.getActivity()）
- **Fragment 恢复模式生命周期**：进程死亡后 Fragment 返回早退（onCreate 中 return-void），后续生命周期方法（onStart/onResume/onStop）仍会被调用。每个方法都需检查恢复标志，跳过 PlayControlHelper 相关操作
- **Fragment.onStop() 必须调用 super**：如果跳过 super.onStop()，FragmentManager 会抛 SuperNotCalledException。恢复模式下应先调 super.onStop() 再跳过后续操作
- **onStart 注册的广播接收器在恢复模式下会崩溃**：广播回调中访问 null 的 mPlayControlHelper。解决方案是恢复模式下不注册广播
- **Activity.onActivityResult 在 Fragment 之前触发**：进程死亡恢复时在 Activity 层拦截外部播放器结果，不调 super 就不会转发给 Fragment，避免 Fragment 访问 null 字段
- **前台服务编译需要 android.jar**：PlaybackKeepAliveService 使用 Notification/NotificationChannel 等框架类，不能用项目 stubs 编译，需使用 Android SDK 的 `platforms/android-34/android.jar` 作为 classpath
- **d8 在 Windows bash 中需要用 d8.bat**：`d8` 可执行文件在 Windows 上只有 `.bat` 版本

### 自动播放下一集 (v1.2.1)
- **MediaSessionCallback.onPlayFromMediaId 的隐式 setWatchStatus(0)**：自动播放下一集时会调用 `setWatchStatus(currentPosition, listener)`。外部播放器场景下内部 `mPlayer` 为 null，`getCurrentPosition()` 返回 0，这个 0 调用会 abort 之前刚发起的正确进度任务并用 0 覆盖 NAS。解决方案是在 onPlayFromMediaId 入口判 `currentPosition <= 0` 直接调 listener 跳过 setWatchStatus
- **VideoItem$Additional 与 VideoV2Vo$Additional 是两个不同的类**：Feature 6 修改了 `VideoV2Vo$Additional.getWatchRatio()`（API 反序列化层），但 `VideoItem.isWatched()` / `isUnWatched()` 用的是 `VideoItem$Additional.getWatchRatio()`（UI 数据层）。这两个类要分清，否则会误判 mod 的影响范围
- **"最近播放"蓝点会遮挡"未观看"黄点**：`VideoCardPresenter.setLastWatchIcon` 在显示蓝点时会强制隐藏黄点。当某一集既是"最近播放过的"又被标为未观看时，黄点不显示。解决方案是 isUnWatched 时跳过蓝点显示逻辑
- **Fragment.onActivityResult 用 getIntExtra("position", -1) 对 VLC 失效**：VLC 用 "extra_position"（long），不设置 "position"。`isVideoWatchToEnd(-1)` 返回 true 会误显示自动播放下一集倒计时。改用 `Common.sUpdatedRatio >= 0.95`（已综合 position/extra_position/end_by 三个来源）

### Leanback Details 焦点切换
- **TVShowDetailsFragment 的 mAdapter 结构**：`mAdapter[0]` = DetailsOverviewRow，`mAdapter[1..N]` = 各季节的 ListRow。每个 ListRow 的 adapter 是 ArrayObjectAdapter，元素是 VideoItem
- **编程切换焦点**：`getRowsFragment().setSelectedPosition(rowIdx, smooth, new ListRowPresenter.SelectItemViewHolderTask(itemIdx))`，rowIdx 是 mAdapter 索引，itemIdx 是行内 episode 索引
- **setupEpisodeRows 只在首次加载时执行**：onResume 不会重新构建行。要在 onResume 切焦点，需要复用现有 mAdapter 而非 mRowAdapters（mRowAdapters 顺序可能与 mAdapter 不一致）
