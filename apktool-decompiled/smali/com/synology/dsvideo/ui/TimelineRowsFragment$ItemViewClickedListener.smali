.class final Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;
.super Ljava/lang/Object;
.source "TimelineRowsFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/TimelineRowsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewClickedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;)V
    .locals 0

    .line 289
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 1

    .line 293
    instance-of p3, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p3, :cond_1

    .line 294
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    const-string p3, "tvshow"

    .line 296
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 297
    new-instance p3, Landroid/content/Intent;

    iget-object p4, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-virtual {p4}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    const-class v0, Lcom/synology/dsvideo/ui/TVShowDetailsActivity;

    invoke-direct {p3, p4, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 299
    :cond_0
    new-instance p3, Landroid/content/Intent;

    iget-object p4, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-virtual {p4}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    const-class v0, Lcom/synology/dsvideo/ui/VideoDetailsActivity;

    invoke-direct {p3, p4, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    const-string p4, "video_id"

    .line 301
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, p4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "video_type"

    .line 302
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, p4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "poster_url"

    .line 303
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 304
    iget-object p2, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    .line 305
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    .line 306
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    const-string p4, "hero"

    .line 304
    invoke-static {p2, p1, p4}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 307
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 308
    iget-object p2, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-virtual {p2, p3, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 289
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
