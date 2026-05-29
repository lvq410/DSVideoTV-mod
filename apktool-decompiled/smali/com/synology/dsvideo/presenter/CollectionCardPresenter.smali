.class public Lcom/synology/dsvideo/presenter/CollectionCardPresenter;
.super Lcom/synology/dsvideo/presenter/ImageCardPresenter;
.source "CollectionCardPresenter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;-><init>()V

    return-void
.end method


# virtual methods
.method public createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
    .locals 1

    .line 38
    new-instance v0, Lcom/synology/dsvideo/presenter/CollectionCardPresenter$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/presenter/CollectionCardPresenter$1;-><init>(Lcom/synology/dsvideo/presenter/CollectionCardPresenter;Landroid/content/Context;)V

    return-object v0
.end method

.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 9

    .line 51
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;

    .line 52
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070058

    .line 53
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    const v1, 0x7f070057

    .line 54
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    .line 56
    invoke-virtual {p1, v7, v8}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setPreviewDimensions(II)V

    .line 57
    instance-of v0, p2, Lcom/synology/dsvideo/model/vo/Collection;

    if-eqz v0, :cond_1

    .line 58
    check-cast p2, Lcom/synology/dsvideo/model/vo/Collection;

    .line 59
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/Collection;->getDisplayTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setTitleText(Ljava/lang/CharSequence;)V

    .line 61
    new-instance v2, Lcom/synology/dsvideo/PreviewImageHandler;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/Collection;->getPreviewUrls()Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Lcom/synology/dsvideo/PreviewImageHandler;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 62
    invoke-virtual {v2}, Lcom/synology/dsvideo/PreviewImageHandler;->hasPreview()Z

    move-result v0

    const/16 v1, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 64
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreviewLayout()Landroid/view/ViewGroup;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 65
    invoke-virtual {p1, v7, v8}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setPreviewDimensions(II)V

    .line 66
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview1()Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview2()Landroid/widget/ImageView;

    move-result-object v4

    .line 67
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview3()Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview4()Landroid/widget/ImageView;

    move-result-object v6

    .line 66
    invoke-virtual/range {v2 .. v8}, Lcom/synology/dsvideo/PreviewImageHandler;->setPreviewImage(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;II)V

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 70
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreviewLayout()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 71
    invoke-virtual {p1, v7, v8}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setMainImageDimensions(II)V

    .line 72
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 73
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/Collection;->getDefaultPoster()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 74
    invoke-virtual {v0}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 75
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    .line 76
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_1
    :goto_0
    return-void
.end method
