.class final Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;
.super Ljava/lang/Object;
.source "VideoDetailsFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoDetailsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewClickedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V
    .locals 0

    .line 450
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Lcom/synology/dsvideo/ui/VideoDetailsFragment$1;)V
    .locals 0

    .line 450
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 2

    .line 455
    instance-of p3, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p3, :cond_0

    .line 456
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 457
    new-instance p3, Landroid/content/Intent;

    iget-object p4, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {p4}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    const-class v0, Lcom/synology/dsvideo/ui/VideoDetailsActivity;

    invoke-direct {p3, p4, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p4, "video_id"

    .line 458
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, p4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "video_type"

    .line 459
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, p4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "poster_url"

    .line 460
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 461
    iget-object p2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$900(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;

    move-result-object p2

    const-string p4, "collection_id"

    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 462
    iget-object p2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$1000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;

    move-result-object p2

    const-string p4, "tvshow_id"

    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 463
    iget-object p2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    .line 464
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    .line 465
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    const-string p4, "hero"

    .line 463
    invoke-static {p2, p1, p4}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 466
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 467
    iget-object p2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {p2, p3, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_1

    .line 468
    :cond_0
    instance-of p1, p2, Lcom/synology/dsvideo/model/CastItem;

    if-eqz p1, :cond_2

    .line 469
    check-cast p2, Lcom/synology/dsvideo/model/CastItem;

    .line 470
    new-instance p1, Lcom/synology/dsvideo/model/FilterData$Condition;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/CastItem;->getCast()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/CastItem;->getCast()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p1, p3, p4}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 471
    iget-object p3, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p3}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$500(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "tvshow_episode"

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    const-string p3, "tvshow"

    goto :goto_0

    :cond_1
    iget-object p3, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p3}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$500(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;

    move-result-object p3

    .line 472
    :goto_0
    new-instance p4, Lcom/synology/dsvideo/model/vo/Library;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getLibraryId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/CastItem;->getCast()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p4, v0, p3, v1}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    invoke-virtual {p4}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object p3

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/CastItem;->getCastType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2, p1}, Lcom/synology/dsvideo/model/FilterData;->addCondition(Ljava/lang/String;Lcom/synology/dsvideo/model/FilterData$Condition;)V

    .line 474
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/synology/dsvideo/data/FilterShareData;->setLibrary(Lcom/synology/dsvideo/model/vo/Library;)V

    .line 476
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-class p3, Lcom/synology/dsvideo/ui/FilterVideosActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 477
    iget-object p2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const/4 p3, 0x0

    new-array p3, p3, [Landroid/support/v4/util/Pair;

    invoke-static {p2, p3}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;[Landroid/support/v4/util/Pair;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p2

    .line 478
    iget-object p3, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {p3, p1, p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 450
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
