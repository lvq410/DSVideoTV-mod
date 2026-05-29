.class Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter;
.super Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter;
.source "TVShowDetailsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/TVShowDetailsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MovieDetailsOverviewLogoPresenter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 364
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 2

    .line 396
    check-cast p2, Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    .line 397
    iget-object v0, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageView;

    .line 398
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->getImageDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 399
    check-cast p1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter;->isBoundToImage(Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter$ViewHolder;Landroid/support/v17/leanback/widget/DetailsOverviewRow;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 402
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;->getParentPresenter()Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;

    move-result-object p2

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;->getParentViewHolder()Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;->notifyOnBindLogo(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;)V

    :cond_0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
    .locals 3

    .line 382
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c004e

    const/4 v2, 0x0

    .line 383
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 385
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f07006a

    .line 386
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    const v2, 0x7f070069

    .line 387
    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 388
    new-instance v2, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v2, v1, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 391
    new-instance p1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;

    invoke-direct {p1, v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p1
.end method
