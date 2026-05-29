.class public Lcom/synology/dsvideo/presenter/SettingCardPresenter;
.super Lcom/synology/dsvideo/presenter/ImageCardPresenter;
.source "SettingCardPresenter.java"


# static fields
.field private static final CARD_HEIGHT:I = 0xc8

.field private static final CARD_WIDTH:I = 0xc8


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 2

    .line 16
    iget-object v0, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast v0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    .line 17
    instance-of v1, p2, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;

    if-eqz v1, :cond_0

    .line 18
    check-cast p2, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;

    .line 19
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setTitleText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xc8

    .line 20
    invoke-virtual {v0, v1, v1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setMainImageDimensions(II)V

    .line 21
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object p1

    .line 22
    invoke-virtual {p2}, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->getIconRes()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    new-instance p2, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {p2}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 23
    invoke-virtual {p2}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    new-instance p2, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {p2}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 24
    invoke-virtual {p2, v1}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    .line 25
    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_0
    return-void
.end method
