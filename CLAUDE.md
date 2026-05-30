# DS Video TV Mod 项目

对群晖 DS Video Android TV 客户端的功能增强修改。

**当前 Mod 版本：v0.2** | 基于原始版本：1.1.8-10085 (ww国际版)

## 修改内容

### Bugfix 1: 搜索页返回键修复
- 搜索页弹出输入法后按遥控器返回键，不再退出搜索页，而是仅关闭输入法
- 修改 `SearchActivity.smali` 和 `SearchGlobalActivity.smali`，添加 `onBackPressed()` 方法

### Bugfix 2: 播放进度同步修复
- 外部播放器未返回 position 时，不再错误标记为"看完"
- 统一所有外部播放器的进度读取逻辑，同时检查 `position`(MX Player) 和 `extra_position`(VLC)
- 修改 `PlayControlHelper.smali` 的 `onActivityResult()` 方法

### Feature 1: 外部播放器选择
- 设置 → 视频设置 → External Player → 7 个选项（Auto / MX Pro / MX Free / VLC / nPlayer / mpv / System Default）
- 选中后 description 显示当前播放器名
- 非 auto 时自动设为第三方播放器模式（兼容 `isForceOpenThirdPartyPlayer()`）
- 选中播放器未安装时自动回退到 auto 检测逻辑

### Feature 2: 随机推荐
- 视频库页面工具栏新增 shuffle 按钮（Search | Filter | Refresh | **Random**）
- 点击打开 FilterVideosActivity（random_mode=true），加载当前库全量视频后 shuffle 取前 20 条
- 随机模式下禁用无限滚动加载更多

## 修改的文件

### Smali 修改
- `smali/.../ui/SearchActivity.smali` — 添加 onBackPressed() 处理 IME
- `smali/.../ui/SearchGlobalActivity.smali` — 同上
- `smali/.../PlayControlHelper.smali` — onActivityResult() 进度修复 + openThirdPartyPlayer() 播放器选择
- `smali/.../GeneralConfig.smali` — 添加 getExternalPlayer()/setExternalPlayer()，修改 isForceOpenThirdPartyPlayer()
- `smali/.../ui/VideoSettingsActivity$VideoSettingFragment.smali` — 替换播放器设置入口和 description
- `smali/.../ui/TabContainerFragment.smali` — setupToolBar() 添加随机推荐按钮
- `smali/.../ui/FilterVideoGridFragment.smali` — 添加 mRandomMode 字段，onContentLoaded() shuffle，禁用 loadMore

### 新增文件
- `smali/.../ui/VideoSettingsActivity$ExternalPlayerSettingFragment.smali` — 播放器选择设置页
- `smali/.../ui/TabContainerFragment$7.smali` — 随机推荐按钮点击监听器
- `res/drawable/icon_btn_shuffle.xml` — shuffle 图标（Material Design）

### 资源修改
- `AndroidManifest.xml` — 添加 nPlayer/mpv 包查询
- `res/values/strings.xml` — 添加播放器名称和随机推荐字符串
- `res/values/ids.xml` — 添加 orb_random ID
- `res/layout/fragment_tab_container.xml` — 添加第 4 个 SearchOrbView

### Feature 3: 已观看视频保留进度条
- 原始设计中 watchRatio == 1.0（已观看）时进度条隐藏，和未看过的视频无法区分
- 修改后显示满宽蓝色进度条
- 修改 VideoCardPresenter、VideoDetailsLogoPresenter、FolderCardPresenter 中的 `< 1.0f` → `<= 1.0f`

### Feature 4: 自动续播
- 设置 → 视频设置 → Auto Resume 开关，默认开启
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
- PlayControlHelper.onActivityResult() 同步存储 fileId + ratio 到 Common 静态字段
- CustomVerticalGridFragment.onResume() 检查待更新标志，遍历 adapter 即时更新

### Feature 8: Tab 顺序调整
- Tab 顺序从「刚添加 → 最近观看 → ...」改为「**最近观看** → 刚添加 → ...」
- 适用于 movie/tvshow/home_video 类型的视频库

## 原始 APK 分析

### 基本信息
- 包名：`com.synology.dsvideo`（与手机版相同）
- 版本：1.1.8 (versionCode 10085)
- minSdk 21 / targetSdk 34 / compileSdk 34
- UI 框架：Android TV Leanback library（横屏 TV 专用 UI）
- 网络层：OkHttp3 + 自定义 SyHttpClient，JSON 解析用 Gson
- 播放器：内置 ExoPlayer + 第三方播放器（VLC / MX Player）
- 图片加载：Glide + OkHttp 集成

### 包结构
```
com.synology.dsvideo/
├── App.java                    # Application，单例模式
├── PlayControlHelper.java       # 核心播放控制（流打开/关闭、播放器启动、进度同步）
├── CacheManager.java           # 视频信息缓存
├── Common.java / Constants.java # 常量
├── Utils.java                  # 工具方法
├── GeneralConfig.java          # 全局配置
├── data/
│   └── FilterShareData.java    # 过滤条件共享（单例，跨 Activity 传递）
├── exception/                  # API 异常
├── leanback/                   # Leanback 自定义组件
├── loader/                     # 数据加载器
│   ├── VideoListLoader.java    # 视频列表（分页）
│   ├── VideoSearchLoader.java  # 视频搜索
│   ├── VideoFilterLoader.java  # 视频过滤
│   ├── CollectionLoader.java   # 收藏夹
│   └── ...
├── model/
│   ├── VideoItem.java          # 视频数据模型（含 Additional 内嵌类）
│   ├── CastItem.java           # 演职人员模型（castType + cast）
│   ├── FilterData.java         # 过滤条件构建
│   └── p002vo/                 # API VO 对象（Gson 反序列化）
│       ├── VideoV2Vo.java      # V2 API 视频 VO
│       ├── VideoVo.java        # V1 API 视频 VO
│       ├── Library.java        # 视频库模型
│       └── ...
├── net/
│   ├── WebApiConnectionManager.java  # 网络请求管理器（所有 API 调用入口）
│   ├── VideoStationAPI.java    # V1 API 名称常量
│   └── VideoStation2API.java   # V2 API 名称常量
├── p003ui/                     # UI 层
│   ├── WelcomeActivity.java    # 启动页（LEANBACK_LAUNCHER）
│   ├── LoginActivity.java      # 登录
│   ├── MainActivity.java       # 主页（库列表 + 首页行）
│   ├── VideoDetailsActivity.java    # 视频详情容器（仅 setContentView）
│   ├── VideoDetailsFragment.java    # 视频详情（Leanback DetailsOverview）
│   ├── TVShowDetailsActivity.java   # 剧集详情容器
│   ├── TVShowDetailsFragment.java   # 剧集详情
│   ├── FilterVideosActivity.java    # 过滤视频结果页
│   ├── FilterVideoGridFragment.java # 过滤视频网格
│   ├── FilterActivity.java          # 过滤条件选择
│   ├── SearchActivity.java          # 搜索
│   ├── PlaybackOverlayActivity.java # 播放器容器
│   ├── PlaybackOverlayFragment.java # 播放器覆盖层
│   ├── VideoSettingsActivity.java   # 视频设置
│   └── widget/                      # 自定义 View
│       ├── CastView.java            # 演员卡片 View
│       ├── CastListRow.java         # 演员行（区分于普通 ListRow）
│       └── ...
├── player/
│   ├── VideoPlayer.java        # ExoPlayer 封装
│   ├── PlaybackControlHelper.java  # 播放控制
│   └── ...
└── presenter/                  # Leanback Presenter 层
    ├── CastPresenter.java      # 演员卡片展示
    ├── CastListRowPresenter.java    # 演员行展示
    ├── VideoCardPresenter.java      # 视频卡片
    ├── VideoDetailsDescriptionPresenter.java  # 详情描述
    └── ...
```

### Activity 导航流
```
WelcomeActivity → LoginActivity → MainActivity
                                      ↓
                                VideoDetailsActivity (movie/home_video/tv_record)
                                TVShowDetailsActivity (tvshow)
                                      ↓
                                PlaybackOverlayActivity (内置播放器)
                                或 第三方播放器 Intent
                                      ↓
                                FilterVideosActivity (点击演员/导演卡片)
```

### 与手机版的关键差异

| 特性 | 手机版 (3.4.7-328) | TV 版 (1.1.8-10085) |
|------|------------------|-------------------|
| UI 框架 | 普通 Activity + Fragment | Leanback DetailsSupportFragment |
| 演员显示 | 文本（ClickableSpan，mod后） | **独立卡片**（CastItem → CastPresenter → CastView） |
| 演员点击 | mod 后可点击 | **原生已支持！** 点击 → FilterVideosActivity |
| 编剧显示 | 有 | **缺失**（setupCastListRow 只添加 director + actor） |
| 外部播放器 | mod 后可选择 | 固定优先级：VLC → MX Pro → MX Free → 系统默认 |
| 进度同步 | mod 后修复 | **存在同样的 bug**（无 position 时设为全时长） |
| 播放器 requestCode | mod 后统一为 0 | MX=1357, Other=1358, VLC=1359（各自独立） |
| 随机推荐 | mod 后有 | 无 |
| VideoItem.libraryId | mod 后添加 | **原生已有**（从 VideoV2Vo 解析） |

### 已有的演员过滤逻辑（TV 版原生）

`VideoDetailsFragment.ItemViewClickedListener.onItemClicked()` 中：
1. 点击 `CastItem` → 创建 `FilterData.Condition`
2. 构建 `Library` 对象（使用 `mPlayControlHelper.getVideoItem().getLibraryId()` + 视频类型）
3. 通过 `FilterShareData.getInstance().setLibrary(library)` 传递过滤条件
4. 启动 `FilterVideosActivity`

**关键发现**：TV 版已原生支持演员/导演点击过滤，比手机版更完善！但缺少编剧(writer)。

### 第三方播放器逻辑

`PlayControlHelper.openThirdPartyPlayer()` 中：
1. 获取 stream URL
2. 优先尝试 VLC（硬编码 `org.videolan.vlc`）
3. 再尝试 MX Player Pro/Free
4. 最后用系统默认播放器
5. 无可用播放器则弹错误对话框

`PlayControlHelper.onActivityResult()` 中：
- MX Player (requestCode=1357): 读 `position` (int ms)
- VLC (requestCode=1359): 读 `extra_position` (long ms)
- Other (requestCode=1358): 不读取进度
- **Bug**: MX 无 position 时 → `setWatchStatus(secondsFromHMS)` 标记为看完
- **Bug**: VLC `extra_position=-1` 时 → 同样标记为看完

### Manifest 中已声明的外部播放器查询
```xml
<queries>
    <package android:name="com.mxtech.videoplayer.pro"/>
    <package android:name="com.mxtech.videoplayer.ad"/>
    <package android:name="org.videolan.vlc"/>
    <intent>
        <action android:name="android.intent.action.VIEW"/>
        <data android:mimeType="video/*"/>
    </intent>
</queries>
```

## 目录结构

```
DSVideoTV-mod/
├── AndroidTV-DSvideo.1.1.8-10085.ww.apk  # 原始 APK
├── CLAUDE.md
├── java_src/                              # jadx 反编译参考源码
│   ├── resources/                         # 资源（AndroidManifest.xml 等）
│   └── sources/                           # Java 源码
└── apktool-decompiled/                    # apktool 反编译工作目录（smali + 资源）
```

## 本机环境

同 DSVideo-mod 项目，参见 `D:\Workspace4Course\mine\DSVideo-mod\CLAUDE.md`

| 工具 | 路径 |
|------|------|
| JDK 17 | `D:\java\jdk-17.0.0.1` |
| apktool 2.11.0 | `D:\ProgramFiles\apktool\apktool.jar` |
| jadx 1.5.5 | `D:\ProgramFiles\jadx\bin\jadx.bat` |
| Android SDK | `%LOCALAPPDATA%\Android\Sdk` |
| 签名密钥 | 复用 DSVideo-mod 的 `dsvideo-sign.jks`（密码: dsvideo123, alias: dsvideo） |

## 构建流程

同 DSVideo-mod，参见其 CLAUDE.md 的构建流程章节。
