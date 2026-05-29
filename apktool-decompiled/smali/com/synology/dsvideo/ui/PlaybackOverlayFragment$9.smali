.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$9;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlaybackOverlayFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->saveSubtitleOffset()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/sylib/net/NetworkTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$9;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 383
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$9;->doNetworkAction()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected doNetworkAction()Ljava/lang/Void;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 385
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$9;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitle()Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v0

    .line 386
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v1

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/SubtitleItem;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$9;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    .line 387
    invoke-static {v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedFile()Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/synology/dsvideo/SubtitleOffsetManager;->getOffset()J

    move-result-wide v3

    .line 386
    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->setSubtitleOffset(Ljava/lang/String;Ljava/lang/String;J)V

    const/4 v0, 0x0

    return-object v0
.end method
