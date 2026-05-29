.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->onAudioTrackChanged()V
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

    .line 444
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGiveUpInputPinCode()V
    .locals 1

    .line 455
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;->onGiveUpInputPinCode()V

    return-void
.end method

.method public onStreamOpenFailed()V
    .locals 1

    .line 451
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;->onStreamOpenFailed()V

    return-void
.end method

.method public onStreamOpened(Lcom/synology/dsvideo/model/vo/StreamInfoVo;)V
    .locals 3

    .line 446
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getCurrentPosition()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/PlayControlHelper;->setWatchPosition(J)V

    .line 447
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;->onStreamOpened(Lcom/synology/dsvideo/model/vo/StreamInfoVo;)V

    return-void
.end method
