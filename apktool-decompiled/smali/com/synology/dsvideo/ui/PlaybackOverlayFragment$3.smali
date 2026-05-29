.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoLoaded(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;)V"
        }
    .end annotation

    .line 218
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/PlaybackControlHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/PlaybackControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->updateControlsRow()V

    .line 221
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 222
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItem;

    .line 223
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/model/VideoItem;)Landroid/media/session/MediaSession$QueueItem;

    move-result-object v0

    .line 224
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 226
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1000(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Landroid/media/session/MediaSession;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/session/MediaSession;->setQueue(Ljava/util/List;)V

    .line 227
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1000(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Landroid/media/session/MediaSession;

    move-result-object p1

    const-string v0, "Play Queue"

    invoke-virtual {p1, v0}, Landroid/media/session/MediaSession;->setQueueTitle(Ljava/lang/CharSequence;)V

    return-void
.end method
