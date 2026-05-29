.class Lcom/synology/dsvideo/PlayControlHelper$35;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->openHLSStream(ZZZ)V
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

.field final synthetic val$forceOpenVTE:Z

.field final synthetic val$profile:Ljava/lang/String;

.field final synthetic val$trackId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 840
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->val$profile:Ljava/lang/String;

    iput-object p3, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->val$trackId:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->val$forceOpenVTE:Z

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

    .line 842
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v1

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$600(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "hls"

    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->val$profile:Ljava/lang/String;

    iget-object v5, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->val$trackId:Ljava/lang/String;

    iget-boolean v6, p0, Lcom/synology/dsvideo/PlayControlHelper$35;->val$forceOpenVTE:Z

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

    .line 840
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper$35;->doNetworkAction()Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    move-result-object v0

    return-object v0
.end method
