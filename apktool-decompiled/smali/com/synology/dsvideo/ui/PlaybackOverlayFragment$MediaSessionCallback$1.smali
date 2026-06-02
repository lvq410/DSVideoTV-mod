.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->onPlayFromMediaId(Ljava/lang/String;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

.field final synthetic val$index:I

.field final synthetic val$item:Lcom/synology/dsvideo/model/VideoItem;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;ILcom/synology/dsvideo/model/VideoItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 860
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iput p2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$index:I

    iput-object p3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWatchStatusSet()V
    .locals 4

    .line 862
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2200(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayQueueHelper;

    move-result-object v0

    iget v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$index:I

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/PlayQueueHelper;->setCurrentPlayIndex(I)V

    .line 863
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v2, v2, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/PlayControlHelper;->setVideoItem(Lcom/synology/dsvideo/model/VideoItem;Z)V

    .line 864
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    new-instance v1, Lcom/synology/dsvideo/model/Video$VideoBuilder;

    invoke-direct {v1}, Lcom/synology/dsvideo/model/Video$VideoBuilder;-><init>()V

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;

    .line 865
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->id(J)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;

    .line 866
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getDisplayTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->title(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;

    .line 867
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->description(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;

    .line 868
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->category(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;

    .line 869
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->cardImageUrl(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;

    .line 870
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->bgImageUrl(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    .line 871
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->build()Lcom/synology/dsvideo/model/Video;

    move-result-object v1

    .line 864
    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2402(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/model/Video;)Lcom/synology/dsvideo/model/Video;

    .line 872
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/PlaybackControlHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v1, v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/model/Video;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->setVideo(Lcom/synology/dsvideo/model/Video;)V

    .line 873
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2502(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)Z

    .line 874
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2602(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)Z

    .line 875
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    iget-object v1, v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->resumePlayBackThenOpenStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V

    # [MOD] 保存自动播放切到的 VideoItem.id，TVShowDetailsFragment.onResume 用它切换焦点
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback$1;->val$item:Lcom/synology/dsvideo/model/VideoItem;
    if-eqz v0, :cond_no_save_id
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/synology/dsvideo/Common;->sLastAutoPlayedVideoId:Ljava/lang/String;
    :cond_no_save_id

    return-void
.end method
