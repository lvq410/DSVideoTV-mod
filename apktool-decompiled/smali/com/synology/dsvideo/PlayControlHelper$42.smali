.class Lcom/synology/dsvideo/PlayControlHelper$42;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->openRawStream()V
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
        "Lcom/synology/dsvideo/model/vo/StreamInfoVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 1032
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$42;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/vo/StreamInfoVo;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1034
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$42;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v1

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$42;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$600(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "raw"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->openStream(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/StreamInfoVo;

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

    .line 1032
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper$42;->doNetworkAction()Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    move-result-object v0

    return-object v0
.end method
