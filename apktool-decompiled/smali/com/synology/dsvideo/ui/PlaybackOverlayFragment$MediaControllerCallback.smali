.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;
.super Landroid/media/session/MediaController$Callback;
.source "PlaybackOverlayFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MediaControllerCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 992
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;)V
    .locals 0

    .line 992
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .locals 0

    .line 1007
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/PlaybackControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->onMetadataChanged()V

    .line 1008
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$3300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .locals 0

    .line 999
    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result p1

    if-eqz p1, :cond_0

    .line 1001
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/PlaybackControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->updateProgress()V

    :cond_0
    return-void
.end method
