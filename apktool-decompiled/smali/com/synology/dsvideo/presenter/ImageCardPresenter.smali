.class public abstract Lcom/synology/dsvideo/presenter/ImageCardPresenter;
.super Landroid/support/v17/leanback/widget/Presenter;
.source "ImageCardPresenter.java"


# instance fields
.field private mDefaultBackgroundColor:I

.field private mDefaultTitleColor:I

.field private mSelectedBackgroundColor:I

.field private mSelectedTitleColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/Presenter;-><init>()V

    const/4 v0, -0x1

    .line 32
    iput v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mSelectedBackgroundColor:I

    .line 33
    iput v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mDefaultBackgroundColor:I

    .line 35
    iput v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mSelectedTitleColor:I

    .line 36
    iput v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mDefaultTitleColor:I

    return-void
.end method


# virtual methods
.method public createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
    .locals 1

    .line 53
    new-instance v0, Lcom/synology/dsvideo/presenter/ImageCardPresenter$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/presenter/ImageCardPresenter$1;-><init>(Lcom/synology/dsvideo/presenter/ImageCardPresenter;Landroid/content/Context;)V

    return-object v0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
    .locals 2

    .line 40
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060036

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mDefaultBackgroundColor:I

    .line 41
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600a9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mSelectedBackgroundColor:I

    .line 42
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060031

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mSelectedTitleColor:I

    .line 43
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060030

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mDefaultTitleColor:I

    .line 45
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    move-result-object p1

    const/4 v0, 0x1

    .line 46
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setFocusable(Z)V

    .line 47
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setFocusableInTouchMode(Z)V

    const/4 v0, 0x0

    .line 48
    invoke-virtual {p0, p1, v0}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->updateCardBackgroundColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 49
    new-instance v0, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    invoke-direct {v0, p1}, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public onUnbindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)V
    .locals 1

    .line 66
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    const/4 v0, 0x0

    .line 69
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setBadgeImage(Landroid/graphics/drawable/Drawable;)V

    .line 70
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setMainImage(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected updateCardBackgroundColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V
    .locals 1

    if-eqz p2, :cond_0

    .line 74
    iget p2, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mSelectedBackgroundColor:I

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mDefaultBackgroundColor:I

    .line 78
    :goto_0
    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setBackgroundColor(I)V

    const v0, 0x7f0a00c2

    .line 79
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method protected updateTitleTextColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 83
    iget p2, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mSelectedTitleColor:I

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->mDefaultTitleColor:I

    .line 84
    :goto_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getTitleView()Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method protected updateTitleTextEllipsize(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V
    .locals 2

    if-eqz p2, :cond_0

    .line 88
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 89
    :goto_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getTitleView()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 90
    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getTitleView()Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-void
.end method
