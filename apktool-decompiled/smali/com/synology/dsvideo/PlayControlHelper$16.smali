.class Lcom/synology/dsvideo/PlayControlHelper$16;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getNearDateVideos(Ljava/lang/String;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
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
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$videoType:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;)V
    .locals 0

    .line 496
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$16;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$16;->val$videoType:Ljava/lang/String;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 498
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$16;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$16;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$300(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem;->getLibraryId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper$16;->val$videoType:Ljava/lang/String;

    const/4 v3, 0x0

    const/16 v4, 0x3e8

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getRelatedVideos(Ljava/lang/String;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 496
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper$16;->doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method
