.class Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$3;
.super Ljava/lang/Object;
.source "FilterActivity.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->loadDataFromDS()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/MetadataV2Vo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V
    .locals 0

    .line 363
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$3;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/MetadataV2Vo;)V
    .locals 3

    .line 365
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$3;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 368
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 369
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/MetadataV2Vo;->getMetadatas()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 370
    new-instance v2, Lcom/synology/dsvideo/model/FilterData$Condition;

    invoke-direct {v2, v1, v1}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 372
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$3;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$700(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;Ljava/util/List;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 363
    check-cast p1, Lcom/synology/dsvideo/model/vo/MetadataV2Vo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$3;->onComplete(Lcom/synology/dsvideo/model/vo/MetadataV2Vo;)V

    return-void
.end method
