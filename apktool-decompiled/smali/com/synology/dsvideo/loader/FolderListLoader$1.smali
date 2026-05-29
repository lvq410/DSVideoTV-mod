.class Lcom/synology/dsvideo/loader/FolderListLoader$1;
.super Lcom/synology/sylib/net/NetworkTask;
.source "FolderListLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/loader/FolderListLoader;->loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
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
        "Lcom/synology/dsvideo/model/FolderItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/loader/FolderListLoader;

.field final synthetic val$limit:I

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/loader/FolderListLoader;II)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/synology/dsvideo/loader/FolderListLoader$1;->this$0:Lcom/synology/dsvideo/loader/FolderListLoader;

    iput p2, p0, Lcom/synology/dsvideo/loader/FolderListLoader$1;->val$offset:I

    iput p3, p0, Lcom/synology/dsvideo/loader/FolderListLoader$1;->val$limit:I

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/FolderItems;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/loader/FolderListLoader$1;->this$0:Lcom/synology/dsvideo/loader/FolderListLoader;

    invoke-virtual {v1}, Lcom/synology/dsvideo/loader/FolderListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    invoke-static {}, Lcom/synology/dsvideo/loader/FolderListLoader;->access$000()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/synology/dsvideo/loader/FolderListLoader$1;->val$offset:I

    iget v4, p0, Lcom/synology/dsvideo/loader/FolderListLoader$1;->val$limit:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getFolderContent(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/FolderItems;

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

    .line 42
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/FolderListLoader$1;->doNetworkAction()Lcom/synology/dsvideo/model/FolderItems;

    move-result-object v0

    return-object v0
.end method
