.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;
.super Landroid/media/session/MediaSession$Callback;
.source "PlaybackOverlayFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MediaSessionCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 845
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Landroid/media/session/MediaSession$Callback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;)V
    .locals 0

    .line 845
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    return-void
.end method


# virtual methods
.method public onFastForward()V
    .locals 6

    .line 918
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1500(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/VideoPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 920
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)I

    move-result v0

    .line 921
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;I)V

    .line 922
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1500(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/VideoPlayer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/player/VideoPlayer;->getCurrentPosition()J

    move-result-wide v2

    const-wide/16 v4, 0x2710

    add-long/2addr v2, v4

    invoke-static {v1, v2, v3}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;J)V

    .line 923
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;I)V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 2

    .line 883
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2100(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)V

    return-void
.end method

.method public onPlay()V
    .locals 2

    .line 849
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2100(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)V

    return-void
.end method

.method public onPlayFromMediaId(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 6

    .line 855
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 856
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2200(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayQueueHelper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/synology/dsvideo/PlayQueueHelper;->getVideoItem(I)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 859
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2100(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)V

    .line 860
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getCurrentPosition()J

    move-result-wide v1

    new-instance v3, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;

    invoke-direct {v3, p0, p1, p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;ILcom/synology/dsvideo/model/VideoItem;)V

    # [MOD] currentPosition <= 0 (外部播放器场景 mPlayer 为 null 总返回 0) 时跳过 setWatchStatus
    # 否则会 abort PlayControlHelper.onActivityResult 中已发起的正确进度更新任务
    const-wide/16 v4, 0x0
    cmp-long p1, v1, v4
    if-gtz p1, :cond_call_set
    invoke-interface {v3}, Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;->onWatchStatusSet()V
    return-void

    :cond_call_set
    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(JLcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V

    :cond_0
    return-void
.end method

.method public onRewind()V
    .locals 6

    .line 930
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)I

    move-result v0

    .line 931
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/4 v2, 0x5

    invoke-static {v1, v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;I)V

    .line 932
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1500(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/VideoPlayer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/player/VideoPlayer;->getCurrentPosition()J

    move-result-wide v2

    const-wide/16 v4, 0x2710

    sub-long/2addr v2, v4

    invoke-static {v1, v2, v3}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;J)V

    .line 933
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;I)V

    return-void
.end method

.method public onSeekTo(J)V
    .locals 1

    .line 938
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0, p1, p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;J)V

    return-void
.end method

.method public onSkipToNext()V
    .locals 3

    .line 889
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "auto_play"

    const/4 v2, 0x1

    .line 890
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 892
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2200(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayQueueHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayQueueHelper;->getNextPlayIndex()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 894
    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object v2

    .line 895
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v2

    .line 896
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Landroid/media/session/MediaController$TransportControls;->playFromMediaId(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public onSkipToPrevious()V
    .locals 3

    .line 903
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/16 v1, 0x9

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;I)V

    .line 905
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "auto_play"

    const/4 v2, 0x1

    .line 906
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 908
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2200(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayQueueHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayQueueHelper;->getPreviousPlayIndex()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 910
    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object v2

    .line 911
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v2

    .line 912
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Landroid/media/session/MediaController$TransportControls;->playFromMediaId(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method
