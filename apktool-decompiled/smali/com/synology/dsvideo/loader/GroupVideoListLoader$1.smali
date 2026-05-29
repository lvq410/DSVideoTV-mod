.class Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;
.super Lcom/synology/sylib/net/NetworkTask;
.source "GroupVideoListLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/loader/GroupVideoListLoader;->loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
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
.field final synthetic this$0:Lcom/synology/dsvideo/loader/GroupVideoListLoader;

.field final synthetic val$limit:I

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/loader/GroupVideoListLoader;II)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;->this$0:Lcom/synology/dsvideo/loader/GroupVideoListLoader;

    iput p2, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;->val$offset:I

    iput p3, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;->val$limit:I

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;->this$0:Lcom/synology/dsvideo/loader/GroupVideoListLoader;

    invoke-virtual {v1}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    invoke-static {}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->access$000()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->access$100()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;->val$offset:I

    iget v5, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;->val$limit:I

    invoke-virtual/range {v0 .. v5}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getRecordingGroupVideos(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 41
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;->doNetworkAction()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method
