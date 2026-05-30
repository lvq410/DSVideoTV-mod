.class public Lcom/synology/dsvideo/presenter/FolderCardPresenter;
.super Lcom/synology/dsvideo/presenter/ImageCardPresenter;
.source "FolderCardPresenter.java"


# instance fields
.field private mDisplayUnwatchMark:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;-><init>()V

    .line 43
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->displayUnWatchMark()Z

    move-result v0

    iput-boolean v0, p0, Lcom/synology/dsvideo/presenter/FolderCardPresenter;->mDisplayUnwatchMark:Z

    return-void
.end method

.method private setUnwatchMark(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/FolderItem;)V
    .locals 2

    .line 125
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getUnwatchedImage()Landroid/view/View;

    move-result-object p1

    const-string v0, "tvshow"

    .line 126
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 127
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 129
    :cond_0
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->isUnWatched()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-boolean p2, p0, Lcom/synology/dsvideo/presenter/FolderCardPresenter;->mDisplayUnwatchMark:Z

    if-eqz p2, :cond_1

    const/4 p2, 0x0

    .line 130
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 131
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v0, 0xa

    .line 132
    invoke-virtual {p2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v0, 0x15

    .line 133
    invoke-virtual {p2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 134
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 136
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private setWatchRatio(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/FolderItem;)V
    .locals 2

    .line 112
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 113
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setWatchRatioFieldWidth(I)V

    .line 114
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getWatchRatio()F

    move-result p2

    const/4 v1, 0x0

    cmpl-float v1, p2, v1

    if-lez v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, p2, v1

    # [MOD] watchRatio == 1.0 也显示满宽进度条
    if-gtz v1, :cond_0

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int p2, v0

    .line 117
    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setWatchRatioBarWidth(I)V

    .line 118
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getWatchRatioField()Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 120
    :cond_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getWatchRatioField()Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
    .locals 1

    .line 48
    new-instance v0, Lcom/synology/dsvideo/presenter/FolderCardPresenter$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/presenter/FolderCardPresenter$1;-><init>(Lcom/synology/dsvideo/presenter/FolderCardPresenter;Landroid/content/Context;)V

    return-object v0
.end method

.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 9

    .line 61
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;

    .line 63
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070058

    .line 64
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    const v1, 0x7f070057

    .line 65
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    .line 67
    instance-of v0, p2, Lcom/synology/dsvideo/model/FolderItem;

    if-eqz v0, :cond_2

    .line 68
    check-cast p2, Lcom/synology/dsvideo/model/FolderItem;

    .line 70
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->isFolder()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    .line 71
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setTitleText(Ljava/lang/CharSequence;)V

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Files :"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getFileCount()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setContentText(Ljava/lang/CharSequence;)V

    .line 73
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getWatchRatioField()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 74
    new-instance v0, Lcom/synology/dsvideo/PreviewImageHandler;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getPreviewUrls()Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, v3, p2}, Lcom/synology/dsvideo/PreviewImageHandler;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 75
    invoke-virtual {v0}, Lcom/synology/dsvideo/PreviewImageHandler;->hasPreview()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 76
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 77
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreviewLayout()Landroid/view/ViewGroup;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 78
    invoke-virtual {p1, v7, v8}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setPreviewDimensions(II)V

    .line 79
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview1()Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview2()Landroid/widget/ImageView;

    move-result-object v4

    .line 80
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview3()Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview4()Landroid/widget/ImageView;

    move-result-object v6

    move-object v2, v0

    .line 79
    invoke-virtual/range {v2 .. v8}, Lcom/synology/dsvideo/PreviewImageHandler;->setPreviewImage(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;II)V

    goto/16 :goto_0

    .line 82
    :cond_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 83
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreviewLayout()Landroid/view/ViewGroup;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 84
    invoke-virtual {p1, v7, v8}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setMainImageDimensions(II)V

    .line 85
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object p2

    const v0, 0x7f080068

    .line 86
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 87
    invoke-virtual {v0}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 88
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    .line 89
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    goto :goto_0

    .line 92
    :cond_1
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 93
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreviewLayout()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 94
    invoke-virtual {p1, v7, v8}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setMainImageDimensions(II)V

    .line 95
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/presenter/FolderCardPresenter;->setWatchRatio(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/FolderItem;)V

    .line 96
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/presenter/FolderCardPresenter;->setUnwatchMark(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/FolderItem;)V

    .line 97
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setTitleText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 100
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 101
    invoke-virtual {v0, p2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 102
    invoke-virtual {v0}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 103
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    .line 104
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_2
    :goto_0
    return-void
.end method
