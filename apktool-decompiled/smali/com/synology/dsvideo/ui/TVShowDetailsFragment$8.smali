.class Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;
.super Ljava/lang/Object;
.source "TVShowDetailsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->updateWatchRatio()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V
    .locals 0

    .line 251
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 4

    .line 253
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 254
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$900(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)V

    .line 255
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$1000(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 256
    :goto_0
    iget-object v2, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 257
    iget-object v2, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/VideoItem;

    .line 258
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz v3, :cond_0

    .line 260
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/VideoItem;->getWatchRatio()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/synology/dsvideo/model/VideoItem;->setWatchRatio(F)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 263
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$1200(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 264
    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->notifyArrayItemRangeChanged(II)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 251
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
