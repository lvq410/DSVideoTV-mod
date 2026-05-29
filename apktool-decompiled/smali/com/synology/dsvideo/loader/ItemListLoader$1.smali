.class Lcom/synology/dsvideo/loader/ItemListLoader$1;
.super Ljava/lang/Object;
.source "ItemListLoader.java"

# interfaces
.implements Lcom/synology/dsvideo/loader/OnItemListLoadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/loader/ItemListLoader;->loadVideoList(ILcom/synology/dsvideo/loader/OnItemListLoadListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/dsvideo/loader/OnItemListLoadListener<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/loader/ItemListLoader;

.field final synthetic val$Items:Lcom/synology/dsvideo/model/GeneralItems;

.field final synthetic val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/loader/ItemListLoader;ILcom/synology/dsvideo/model/GeneralItems;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->this$0:Lcom/synology/dsvideo/loader/ItemListLoader;

    iput p2, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->val$offset:I

    iput-object p3, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->val$Items:Lcom/synology/dsvideo/model/GeneralItems;

    iput-object p4, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetError(I)V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->this$0:Lcom/synology/dsvideo/loader/ItemListLoader;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->access$002(Lcom/synology/dsvideo/loader/ItemListLoader;Z)Z

    .line 75
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    if-eqz v0, :cond_0

    .line 76
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/loader/OnItemListLoadListener;->onGetError(I)V

    :cond_0
    return-void
.end method

.method public onVideoListLoaded(Lcom/synology/dsvideo/model/GeneralItems;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->this$0:Lcom/synology/dsvideo/loader/ItemListLoader;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->access$002(Lcom/synology/dsvideo/loader/ItemListLoader;Z)Z

    .line 60
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->this$0:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/GeneralItems;->getTotal()I

    move-result v1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->access$102(Lcom/synology/dsvideo/loader/ItemListLoader;I)I

    .line 61
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->this$0:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/GeneralItems;->getOffset()I

    move-result v1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/GeneralItems;->getItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->access$202(Lcom/synology/dsvideo/loader/ItemListLoader;I)I

    .line 62
    iget v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->val$offset:I

    if-nez v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->this$0:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/loader/ItemListLoader;->putVideoCache(Lcom/synology/dsvideo/model/GeneralItems;)V

    goto :goto_0

    .line 64
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->val$Items:Lcom/synology/dsvideo/model/GeneralItems;

    if-eqz v0, :cond_1

    .line 65
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/GeneralItems;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/GeneralItems;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 67
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader$1;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    if-eqz v0, :cond_2

    .line 68
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/loader/OnItemListLoadListener;->onVideoListLoaded(Lcom/synology/dsvideo/model/GeneralItems;)V

    :cond_2
    return-void
.end method
