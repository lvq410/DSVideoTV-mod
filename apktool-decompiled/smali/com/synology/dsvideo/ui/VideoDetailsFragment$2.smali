.class Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;
.super Ljava/lang/Object;
.source "VideoDetailsFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getVideoInfo(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetVideoInfo(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 6

    .line 216
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->selectLargestFile()V

    .line 220
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$100(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Lcom/synology/dsvideo/model/VideoItem;)V

    .line 221
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$300(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/BackgroundHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    # [MOD] 检查 SharedPreferences 中是否有 recovery_position_ms，有则同步到 NAS
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;
    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    if-eqz v0, :cond_no_recovery
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "recovery_position_ms"
    const-wide/16 v2, -0x1
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v2
    # v2:v3 = recoveryPositionMs
    const-wide/16 v4, 0x0
    cmp-long v1, v2, v4
    if-lez v1, :cond_no_recovery

    # 有待恢复的进度 → 调用 setWatchStatus 同步到 NAS
    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;
    invoke-static {v1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;
    move-result-object v1
    invoke-virtual {v1, v2, v3}, Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(J)V

    # 清除 recovery 数据
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "recovery_position_ms"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v1, "pending_ext_file_id"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_no_recovery
    return-void
.end method
