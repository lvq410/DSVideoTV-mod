.class public Lcom/synology/dsvideo/presenter/RelatedVideoCardPresenter;
.super Lcom/synology/dsvideo/presenter/ImageCardPresenter;
.source "RelatedVideoCardPresenter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;-><init>()V

    return-void
.end method

.method private setCardDimensions(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 4

    .line 65
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 68
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->isFromCollection()Z

    move-result v1

    if-eqz v1, :cond_0

    const p2, 0x7f070056

    .line 69
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const v1, 0x7f070055

    .line 70
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto/16 :goto_1

    .line 72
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

    .line 81
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const v1, 0x7f07005d

    .line 82
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_1

    :pswitch_1
    const p2, 0x7f07005c

    .line 75
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const v1, 0x7f07005b

    .line 76
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 86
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


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 2

    .line 39
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    .line 41
    instance-of v0, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz v0, :cond_2

    .line 42
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 43
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/presenter/RelatedVideoCardPresenter;->setCardDimensions(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Lcom/synology/dsvideo/model/VideoItem;)V

    const-string v0, "tvshow_episode"

    .line 46
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getTagline()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 48
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 49
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100197

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 51
    :cond_1
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setTitleText(Ljava/lang/CharSequence;)V

    .line 53
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 55
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 56
    invoke-virtual {v0, p2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 57
    invoke-virtual {v0}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    new-instance v0, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v0}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 58
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    .line 59
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_2
    return-void
.end method
