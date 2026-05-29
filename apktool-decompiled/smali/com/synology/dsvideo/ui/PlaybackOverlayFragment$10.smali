.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$10;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlaybackOverlayFragment.java"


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
        "Lcom/synology/sylib/net/NetworkTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Lcom/synology/dsvideo/player/Subtitle;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 395
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$10;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/player/Subtitle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$10;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    .line 398
    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitle()Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/SubtitleItem;->getUri()Ljava/lang/String;

    move-result-object v1

    .line 397
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->downloadSubtitle(Ljava/lang/String;)Lcom/synology/dsvideo/player/Subtitle;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 395
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$10;->doNetworkAction()Lcom/synology/dsvideo/player/Subtitle;

    move-result-object v0

    return-object v0
.end method
