.class Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;
.super Ljava/lang/Object;
.source "VideoDetailsFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getRelatedVideos()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V
    .locals 0

    .line 374
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetRelatedVideos(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;)V"
        }
    .end annotation

    .line 377
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 380
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 383
    :cond_1
    new-instance v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v1, Lcom/synology/dsvideo/presenter/RelatedVideoCardPresenter;

    invoke-direct {v1}, Lcom/synology/dsvideo/presenter/RelatedVideoCardPresenter;-><init>()V

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    const/4 v1, 0x0

    .line 384
    invoke-virtual {v0, v1, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 385
    new-instance p1, Landroid/support/v17/leanback/widget/HeaderItem;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    const v2, 0x7f10011a

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/support/v17/leanback/widget/HeaderItem;-><init>(Ljava/lang/String;)V

    .line 386
    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    new-instance v2, Landroid/support/v17/leanback/widget/ListRow;

    invoke-direct {v2, p1, v0}, Landroid/support/v17/leanback/widget/ListRow;-><init>(Landroid/support/v17/leanback/widget/HeaderItem;Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    invoke-static {v1, v2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$702(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Landroid/support/v17/leanback/widget/ListRow;)Landroid/support/v17/leanback/widget/ListRow;

    .line 387
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 388
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$700(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/ListRow;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(ILjava/lang/Object;)V

    goto :goto_0

    .line 390
    :cond_2
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$800(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$700(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/ListRow;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
