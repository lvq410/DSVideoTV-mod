.class public Lcom/synology/dsvideo/presenter/VideoCardPresenter;
.super Lcom/synology/dsvideo/presenter/ImageCardPresenter;
.source "VideoCardPresenter.java"


# instance fields
.field private mDisplayUnwatchMark:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;-><init>()V

    .line 41
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->displayUnWatchMark()Z

    move-result v0

    iput-boolean v0, p0, Lcom/synology/dsvideo/presenter/VideoCardPresenter;->mDisplayUnwatchMark:Z

    return-void
.end method

.method private setCardDimensions(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 4

    .line 73
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 76
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->isFromCollection()Z

    move-result v1

    if-eqz v1, :cond_0

    const p2, 0x7f070056

    .line 77
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const v1, 0x7f070055

    .line 78
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto/16 :goto_1

    .line 80
    :cond_0
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "tv_record"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_1
    const-string v1, "home_video"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_2
    const-string v1, "tvshow_episode"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_3
    const-string v1, "movie"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x1

    goto :goto_0

    :sswitch_4
    const-string v1, "tvshow"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_0

    :cond_5
    const/4 v3, 0x0

    :goto_0
    packed-switch v3, :pswitch_data_0

    const/4 p2, 0x0

    const/4 v0, 0x0

    goto :goto_1

    :pswitch_0
    const p2, 0x7f07005e

    .line 89
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const v1, 0x7f07005d

    .line 90
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_1

    :pswitch_1
    const p2, 0x7f07005c

    .line 83
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const v1, 0x7f07005b

    .line 84
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 94
    :goto_1
    invoke-virtual {p1, p2, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setMainImageDimensions(II)V

    return-void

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

.method private setLastWatchIcon(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 2

    const-string v0, "tvshow_episode"

    .line 142
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    # [MOD] 视频已标为未观看时，跳过 last_watched 蓝点逻辑，避免遮挡黄色未观看标记
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->isUnWatched()Z
    move-result v0
    if-nez v0, :cond_0

    .line 143
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->isLastWatchedVideoInTVShow()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 144
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getUnwatchedImage()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 145
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getLastWatchedImage()Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 147
    :cond_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getLastWatchedImage()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 150
    :cond_1
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getLastWatchedImage()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private setUnwatchMark(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 2

    .line 120
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getUnwatchedImage()Landroid/view/View;

    move-result-object p1

    const-string v0, "tvshow"

    .line 121
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 122
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 124
    :cond_0
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->isUnWatched()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/synology/dsvideo/presenter/VideoCardPresenter;->mDisplayUnwatchMark:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 125
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 126
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const-string v1, "tvshow_episode"

    .line 127
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/16 v1, 0x15

    if-eqz p2, :cond_1

    const/16 p2, 0xc

    .line 128
    invoke-virtual {v0, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 129
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_0

    :cond_1
    const/16 p2, 0xa

    .line 131
    invoke-virtual {v0, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 132
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 134
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 136
    :cond_2
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private setWatchRatio(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 4

    .line 98
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 99
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setWatchRatioFieldWidth(I)V

    .line 100
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getWatchRatioField()Landroid/view/View;

    move-result-object v1

    .line 101
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getWatchRatio()F

    move-result v2

    const-string v3, "tvshow"

    .line 102
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/16 v3, 0x8

    if-eqz p2, :cond_0

    .line 103
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    cmpl-float p2, v2, p2

    if-nez p2, :cond_1

    .line 106
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    if-lez p2, :cond_2

    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p2, v2, p2

    # [MOD] watchRatio == 1.0 也显示满宽进度条（原始 if-gez 会跳过 1.0）
    if-gtz p2, :cond_2

    int-to-float p2, v0

    mul-float p2, p2, v2

    float-to-int p2, p2

    .line 110
    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setWatchRatioBarWidth(I)V

    const/4 p1, 0x0

    .line 111
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 113
    :cond_2
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 2

    .line 46
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    .line 48
    instance-of v0, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz v0, :cond_1

    .line 49
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 50
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;->setCardDimensions(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;->setWatchRatio(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;->setUnwatchMark(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;->setLastWatchIcon(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V

    .line 56
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getDisplayTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setTitleText(Ljava/lang/CharSequence;)V

    const-string v0, "tvshow_episode"

    .line 57
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setContentText(Ljava/lang/CharSequence;)V

    .line 61
    :cond_0
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 63
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 64
    invoke-virtual {v0, p2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 65
    invoke-virtual {v0}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 66
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    .line 67
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_1
    return-void
.end method
