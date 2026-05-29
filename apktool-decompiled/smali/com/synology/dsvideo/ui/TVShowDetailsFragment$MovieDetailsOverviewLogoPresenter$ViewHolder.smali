.class Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;
.super Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter$ViewHolder;
.source "TVShowDetailsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 368
    invoke-direct {p0, p1}, Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getParentPresenter()Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;
    .locals 1

    .line 372
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;->mParentPresenter:Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;

    return-object v0
.end method

.method public getParentViewHolder()Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter$ViewHolder;->mParentViewHolder:Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;

    return-object v0
.end method
