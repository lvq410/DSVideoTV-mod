.class Lcom/synology/dsvideo/PlayControlHelper$57;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(JLcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V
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
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$positionMilliSecs:J


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;J)V
    .locals 0

    .line 1324
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$57;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-wide p2, p0, Lcom/synology/dsvideo/PlayControlHelper$57;->val$positionMilliSecs:J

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

    .line 1324
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper$57;->doNetworkAction()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected doNetworkAction()Ljava/lang/Void;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1326
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$57;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$57;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$600(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p0, Lcom/synology/dsvideo/PlayControlHelper$57;->val$positionMilliSecs:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int v3, v2

    invoke-virtual {v0, v1, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->setWatchStatus(Ljava/lang/String;I)V

    const/4 v0, 0x0

    return-object v0
.end method
