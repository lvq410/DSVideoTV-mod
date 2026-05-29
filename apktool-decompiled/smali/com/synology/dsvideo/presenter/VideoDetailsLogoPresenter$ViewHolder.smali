.class Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;
.super Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter$ViewHolder;
.source "VideoDetailsLogoPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field imageView:Landroid/widget/ImageView;

.field watchRatioBar:Landroid/view/View;

.field watchRatioField:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 26
    invoke-direct {p0, p1}, Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0077

    .line 27
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->imageView:Landroid/widget/ImageView;

    const v0, 0x7f0a0193

    .line 28
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->watchRatioField:Landroid/view/View;

    const v0, 0x7f0a0192

    .line 29
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->watchRatioBar:Landroid/view/View;

    return-void
.end method
