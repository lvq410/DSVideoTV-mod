.class Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;
.super Lcom/synology/sylib/net/NetworkTask;
.source "CollectionAddActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->deleteVideo(Lcom/synology/dsvideo/model/vo/Collection;)V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

.field final synthetic val$collection:Lcom/synology/dsvideo/model/vo/Collection;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;Lcom/synology/dsvideo/model/vo/Collection;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;->val$collection:Lcom/synology/dsvideo/model/vo/Collection;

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

    .line 168
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;->doNetworkAction()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected doNetworkAction()Ljava/lang/Void;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->access$000(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;->val$collection:Lcom/synology/dsvideo/model/vo/Collection;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->access$300(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-static {v3}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->access$400(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->collectionDeleteVideo(Lcom/synology/dsvideo/model/vo/Collection;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method
