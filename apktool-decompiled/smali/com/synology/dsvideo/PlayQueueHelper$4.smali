.class Lcom/synology/dsvideo/PlayQueueHelper$4;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayQueueHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayQueueHelper;->loadCollectionVideos()V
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
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayQueueHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayQueueHelper;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/synology/dsvideo/PlayQueueHelper$4;->this$0:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper$4;->this$0:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayQueueHelper;->access$200(Lcom/synology/dsvideo/PlayQueueHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/PlayQueueHelper$4;->this$0:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayQueueHelper;->access$400(Lcom/synology/dsvideo/PlayQueueHelper;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getCollectionVideos(Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 88
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper$4;->doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method
