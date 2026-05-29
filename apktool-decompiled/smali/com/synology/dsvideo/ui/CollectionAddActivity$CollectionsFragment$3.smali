.class Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$3;
.super Ljava/lang/Object;
.source "CollectionAddActivity.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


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
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/CollectionListVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$3;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/CollectionListVo;)V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$3;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 136
    :cond_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/CollectionListVo;->removeShareList()V

    .line 137
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/CollectionListVo;->removeSmartCollection()V

    .line 138
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$3;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/CollectionListVo;->getCollections()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->access$102(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;Ljava/util/List;)Ljava/util/List;

    .line 139
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$3;->this$0:Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->access$200(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 131
    check-cast p1, Lcom/synology/dsvideo/model/vo/CollectionListVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$3;->onComplete(Lcom/synology/dsvideo/model/vo/CollectionListVo;)V

    return-void
.end method
