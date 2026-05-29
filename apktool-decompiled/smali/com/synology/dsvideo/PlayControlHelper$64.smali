.class Lcom/synology/dsvideo/PlayControlHelper$64;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getThirdPartySubtitles(Landroid/support/v4/app/Fragment;)V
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
        "Ljava/util/List<",
        "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 1525
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$64;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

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

    .line 1525
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper$64;->doNetworkAction()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected doNetworkAction()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1527
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$64;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$64;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$600(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getSubtitles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
