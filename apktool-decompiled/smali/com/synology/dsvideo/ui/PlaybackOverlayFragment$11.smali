.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->downloadAndDisplaySub()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/player/Subtitle;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 401
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/player/Subtitle;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 404
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1600(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/SubtitleDisplayer;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1500(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/VideoPlayer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->init(Lcom/synology/dsvideo/player/VideoPlayer;Lcom/synology/dsvideo/player/Subtitle;)V

    .line 405
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1600(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/SubtitleDisplayer;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11$1;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;)V

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->setListener(Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;)V

    .line 414
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1600(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/SubtitleDisplayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->startDisplaySub()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 401
    check-cast p1, Lcom/synology/dsvideo/player/Subtitle;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->onComplete(Lcom/synology/dsvideo/player/Subtitle;)V

    return-void
.end method
