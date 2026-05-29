.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$4;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;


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

    .line 234
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$4;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public needHandlePlayNext()Z
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$4;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1100(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/ui/widget/NextVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->isShow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$4;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->areControlsHidden()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onPlayNextVideo()V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$4;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1100(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/ui/widget/NextVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->onNextPressed()V

    .line 237
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$4;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$600(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    return-void
.end method
