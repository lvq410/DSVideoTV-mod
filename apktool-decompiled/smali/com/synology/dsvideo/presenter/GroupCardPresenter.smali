.class public Lcom/synology/dsvideo/presenter/GroupCardPresenter;
.super Lcom/synology/dsvideo/presenter/ImageCardPresenter;
.source "GroupCardPresenter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;-><init>()V

    return-void
.end method


# virtual methods
.method public createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
    .locals 1

    .line 35
    new-instance v0, Lcom/synology/dsvideo/presenter/GroupCardPresenter$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/presenter/GroupCardPresenter$1;-><init>(Lcom/synology/dsvideo/presenter/GroupCardPresenter;Landroid/content/Context;)V

    return-object v0
.end method

.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 9

    .line 48
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;

    .line 49
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07005e

    .line 50
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    const v1, 0x7f07005d

    .line 51
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    .line 53
    invoke-virtual {p1, v7, v8}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setPreviewDimensions(II)V

    .line 54
    instance-of v0, p2, Lcom/synology/dsvideo/model/GroupItem;

    if-eqz v0, :cond_0

    .line 55
    check-cast p2, Lcom/synology/dsvideo/model/GroupItem;

    .line 56
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/GroupItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setTitleText(Ljava/lang/CharSequence;)V

    .line 58
    new-instance v2, Lcom/synology/dsvideo/PreviewImageHandler;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/GroupItem;->getPreviewUrls()Ljava/util/List;

    move-result-object p2

    invoke-direct {v2, v0, p2}, Lcom/synology/dsvideo/PreviewImageHandler;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 59
    invoke-virtual {v2}, Lcom/synology/dsvideo/PreviewImageHandler;->hasPreview()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 60
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p2

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 61
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreviewLayout()Landroid/view/ViewGroup;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 62
    invoke-virtual {p1, v7, v8}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setPreviewDimensions(II)V

    .line 63
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview1()Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview2()Landroid/widget/ImageView;

    move-result-object v4

    .line 64
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview3()Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->getPreview4()Landroid/widget/ImageView;

    move-result-object v6

    .line 63
    invoke-virtual/range {v2 .. v8}, Lcom/synology/dsvideo/PreviewImageHandler;->setPreviewImage(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;II)V

    :cond_0
    return-void
.end method
