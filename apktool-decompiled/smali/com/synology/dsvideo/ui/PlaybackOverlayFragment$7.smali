.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$7;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getSubtitleOffSet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/prarms/SubtitleOffsetVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$7;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/prarms/SubtitleOffsetVo;)V
    .locals 2

    .line 366
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/prarms/SubtitleOffsetVo;->getOffset()I

    move-result p1

    int-to-long v0, p1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/SubtitleOffsetManager;->setOffset(J)V

    .line 367
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$7;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 364
    check-cast p1, Lcom/synology/dsvideo/model/vo/prarms/SubtitleOffsetVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$7;->onComplete(Lcom/synology/dsvideo/model/vo/prarms/SubtitleOffsetVo;)V

    return-void
.end method
