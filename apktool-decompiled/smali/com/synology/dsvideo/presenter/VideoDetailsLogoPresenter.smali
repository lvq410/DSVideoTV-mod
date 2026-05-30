.class public Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter;
.super Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter;
.source "VideoDetailsLogoPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;
    }
.end annotation


# instance fields
.field private mVideoType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter;->mVideoType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 6

    .line 52
    check-cast p2, Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    .line 53
    check-cast p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;

    .line 56
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->getItem()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->getItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter;->mVideoType:Ljava/lang/String;

    .line 60
    :cond_0
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 63
    iget-object v1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter;->mVideoType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, "tvshow"

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "tv_record"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x4

    goto :goto_0

    :sswitch_1
    const-string v2, "home_video"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x3

    goto :goto_0

    :sswitch_2
    const-string v2, "tvshow_episode"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_3
    const-string v2, "movie"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_4
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v5, 0x0

    :goto_0
    packed-switch v5, :pswitch_data_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    goto :goto_1

    :pswitch_0
    const v1, 0x7f07006c

    .line 72
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    const v2, 0x7f07006b

    .line 73
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_1

    :pswitch_1
    const v1, 0x7f07006a

    .line 66
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    const v2, 0x7f070069

    .line 67
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 77
    :goto_1
    iget-object v2, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->view:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    iget-object v2, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->imageView:Landroid/widget/ImageView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->imageView:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 80
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->getImageDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 82
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->getItem()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz v0, :cond_9

    .line 83
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->getItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItem;

    .line 84
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getWatchRatio()F

    move-result v2

    .line 86
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v3, 0x8

    if-eqz v0, :cond_6

    .line 87
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->watchRatioField:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    cmpl-float v0, v2, v0

    if-nez v0, :cond_7

    .line 90
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->watchRatioField:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_7
    if-lez v0, :cond_8

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v2, v0

    # [MOD] watchRatio == 1.0 也显示满宽进度条
    if-gtz v0, :cond_8

    int-to-float v0, v1

    mul-float v0, v0, v2

    float-to-int v0, v0

    .line 94
    iget-object v1, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->watchRatioBar:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 95
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 96
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->watchRatioBar:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->watchRatioField:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 99
    :cond_8
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->watchRatioField:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 104
    :cond_9
    :goto_2
    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter;->isBoundToImage(Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter$ViewHolder;Landroid/support/v17/leanback/widget/DetailsOverviewRow;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 105
    invoke-virtual {p1}, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->getParentPresenter()Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;

    move-result-object p2

    invoke-virtual {p1}, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;->getParentViewHolder()Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;->notifyOnBindLogo(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;)V

    :cond_a
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x33592781 -> :sswitch_4
        0x6343f30 -> :sswitch_3
        0x42c34e3b -> :sswitch_2
        0x4a04091b -> :sswitch_1
        0x7a8364ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
    .locals 3

    .line 44
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0037

    const/4 v2, 0x0

    .line 45
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 47
    new-instance v0, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;

    invoke-direct {v0, p1}, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method
