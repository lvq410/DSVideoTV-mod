.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$8;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getSubtitleOffSet()V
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

    .line 370
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$8;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 372
    invoke-static {v0, v1}, Lcom/synology/dsvideo/SubtitleOffsetManager;->setOffset(J)V

    .line 373
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$8;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    return-void
.end method
