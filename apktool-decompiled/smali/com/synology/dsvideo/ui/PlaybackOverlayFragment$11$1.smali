.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11$1;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->onComplete(Lcom/synology/dsvideo/player/Subtitle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;)V
    .locals 0

    .line 405
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubtitleUpdate(Ljava/lang/String;)V
    .locals 1

    .line 407
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 408
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    goto :goto_0

    .line 410
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11$1;->this$1:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
