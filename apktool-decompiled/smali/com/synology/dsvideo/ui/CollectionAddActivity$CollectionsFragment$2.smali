.class Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$2;
.super Lcom/synology/sylib/net/NetworkTask;
.source "CollectionAddActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->getCollectionList()V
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
        "Lcom/synology/dsvideo/model/vo/CollectionListVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$2;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/vo/CollectionListVo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$2;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->access$000(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getCollections(ZII)Lcom/synology/dsvideo/model/vo/CollectionListVo;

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

    .line 126
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$2;->doNetworkAction()Lcom/synology/dsvideo/model/vo/CollectionListVo;

    move-result-object v0

    return-object v0
.end method
