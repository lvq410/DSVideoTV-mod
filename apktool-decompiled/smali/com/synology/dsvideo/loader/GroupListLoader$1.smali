.class Lcom/synology/dsvideo/loader/GroupListLoader$1;
.super Lcom/synology/sylib/net/NetworkTask;
.source "GroupListLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/loader/GroupListLoader;->loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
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
        "Lcom/synology/dsvideo/model/GroupItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/loader/GroupListLoader;

.field final synthetic val$limit:I

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/loader/GroupListLoader;II)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/synology/dsvideo/loader/GroupListLoader$1;->this$0:Lcom/synology/dsvideo/loader/GroupListLoader;

    iput p2, p0, Lcom/synology/dsvideo/loader/GroupListLoader$1;->val$offset:I

    iput p3, p0, Lcom/synology/dsvideo/loader/GroupListLoader$1;->val$limit:I

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/GroupItems;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    invoke-static {}, Lcom/synology/dsvideo/loader/GroupListLoader;->access$000()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/synology/dsvideo/loader/GroupListLoader$1;->val$offset:I

    iget v3, p0, Lcom/synology/dsvideo/loader/GroupListLoader$1;->val$limit:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getRecordingGroups(Ljava/lang/String;II)Lcom/synology/dsvideo/model/GroupItems;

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

    .line 39
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupListLoader$1;->doNetworkAction()Lcom/synology/dsvideo/model/GroupItems;

    move-result-object v0

    return-object v0
.end method
