.class public Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "PlaybackOverlayActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 38
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0020

    .line 39
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->setContentView(I)V

    .line 40
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 41
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/16 v0, 0x67

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    return v1

    :cond_0
    const/16 v0, 0x66

    if-ne p1, v0, :cond_1

    .line 68
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    return v1

    .line 72
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/FragmentActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onSearchRequested()Z
    .locals 2

    .line 58
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/synology/dsvideo/ui/SearchActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    return v0
.end method

# [MOD] 进程死亡后拦截外部播放器结果：读取进度并写入 Common 字段 + SP
# Activity 的 onActivityResult 在 Fragment 之前触发，避免 Fragment 接触到 null PlayControlHelper
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 8

    # 检查 PlayControlHelper 是否为 null（进程死亡标志）
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;
    move-result-object v0
    if-nez v0, :cond_normal_path

    # === 进程死亡恢复路径 ===

    # 停止保活服务
    invoke-static {p0}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->stop(Landroid/content/Context;)V

    # 读取 SharedPreferences 中保存的播放上下文
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0

    const-string v1, "pending_ext_file_id"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1

    # fileId 为 null → 无法恢复，直接 finish
    if-eqz v1, :cond_recovery_finish

    const-string v2, "pending_ext_duration_ms"
    const-wide/16 v3, 0x0
    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v2
    # v2:v3 = durationMs

    # durationMs <= 0 → 无法计算比例，直接 finish
    const-wide/16 v4, 0x0
    cmp-long v5, v2, v4
    if-lez v5, :cond_recovery_finish

    # intent 为 null → 无进度数据
    if-eqz p3, :cond_recovery_finish

    # 从外部播放器 intent 读取 position
    # 优先级: position (MX, int) → extra_position (VLC, long) → end_by=playback_completion (MX 自然完成)
    const-wide/16 v4, 0x0
    # v4:v5 = positionMs (初始为 0)

    const-string v6, "position"
    invoke-virtual {p3, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :cond_check_vlc

    const/4 v7, 0x0
    invoke-virtual {p3, v6, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v7
    if-lez v7, :cond_check_completion
    int-to-long v4, v7
    goto :cond_has_position

    :cond_check_vlc
    const-string v6, "extra_position"
    const-wide/16 v4, -0x1
    invoke-virtual {p3, v6, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J
    move-result-wide v4
    const-wide/16 v6, 0x0
    cmp-long v7, v4, v6
    if-gtz v7, :cond_has_position

    :cond_check_completion
    const-wide/16 v4, 0x0
    const-string v6, "end_by"
    invoke-virtual {p3, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v7, "playback_completion"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :cond_recovery_finish
    # 自然播放完成：用全时长作为 position
    move-wide v4, v2

    :cond_has_position
    # v4:v5 = positionMs, v2:v3 = durationMs, v1 = fileId
    # 计算 ratio = min(positionMs / durationMs, 1.0)
    long-to-float v6, v4
    long-to-float v7, v2
    div-float/2addr v6, v7
    const/high16 v7, 0x3f800000    # 1.0f
    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F
    move-result v6

    # 写入 Common 静态字段（即时 UI 更新）
    sput-object v1, Lcom/synology/dsvideo/Common;->sUpdatedFileId:Ljava/lang/String;
    sput v6, Lcom/synology/dsvideo/Common;->sUpdatedRatio:F
    const/4 v7, 0x1
    sput-boolean v7, Lcom/synology/dsvideo/Common;->sPendingWatchUpdate:Z

    # 保存 recovery_position_ms 到 SP（供 VideoDetailsFragment 回调中 NAS 同步用）
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v6, "recovery_position_ms"
    invoke-interface {v0, v6, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    # 清除 pending 数据
    const-string v6, "pending_ext_file_id"
    invoke-interface {v0, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v6, "pending_ext_duration_ms"
    invoke-interface {v0, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_recovery_finish
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->finish()V
    return-void

    :cond_normal_path
    # 正常路径：交给 super → Fragment 处理
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V
    return-void
.end method

# [MOD] 安全网：Activity 销毁时确保保活服务停止
.method protected onDestroy()V
    .locals 0

    invoke-static {p0}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->stop(Landroid/content/Context;)V

    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onDestroy()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 46
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onStop()V

    return-void
.end method

.method public onVisibleBehindCanceled()V
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->pause()V

    .line 53
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onVisibleBehindCanceled()V

    return-void
.end method
