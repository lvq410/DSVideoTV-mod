.class public Lcom/synology/dsvideo/presenter/HeaderPresenter;
.super Landroid/support/v17/leanback/widget/RowHeaderPresenter;
.source "HeaderPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;
    }
.end annotation


# instance fields
.field private final mLayoutResourceId:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/RowHeaderPresenter;-><init>()V

    const v0, 0x7f0c00a8

    .line 21
    iput v0, p0, Lcom/synology/dsvideo/presenter/HeaderPresenter;->mLayoutResourceId:I

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    move-object p2, v0

    goto :goto_0

    .line 38
    :cond_0
    check-cast p2, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/Row;->getHeaderItem()Landroid/support/v17/leanback/widget/HeaderItem;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/DrawerItem;

    .line 39
    :goto_0
    move-object v1, p1

    check-cast v1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;

    if-nez p2, :cond_1

    .line 41
    iget-object p2, v1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    iget-object p2, v1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 43
    invoke-virtual {p0}, Lcom/synology/dsvideo/presenter/HeaderPresenter;->isNullItemVisibilityGone()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 44
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 47
    :cond_1
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 48
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/DrawerItem;->getIconRes()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 49
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/DrawerItem;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
    .locals 3

    .line 26
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget v1, p0, Lcom/synology/dsvideo/presenter/HeaderPresenter;->mLayoutResourceId:I

    const/4 v2, 0x0

    .line 27
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 29
    new-instance v1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    .line 30
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090001

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    iput p1, v1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mUnselectAlpha:F

    const/4 p1, 0x0

    .line 32
    invoke-virtual {p0, v1, p1}, Lcom/synology/dsvideo/presenter/HeaderPresenter;->setSelectLevel(Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;F)V

    return-object v1
.end method

.method protected onSelectLevelChanged(Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;)V
    .locals 5

    .line 63
    move-object v0, p1

    check-cast v0, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;

    .line 64
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;->getSelectLevel()F

    move-result v1

    .line 65
    iget-object p1, p1, Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;->view:Landroid/view/View;

    iget v2, v0, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mUnselectAlpha:F

    iget v3, v0, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mUnselectAlpha:F

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v3, v4, v3

    mul-float v3, v3, v1

    add-float/2addr v2, v3

    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    cmpl-float p1, v1, v4

    if-nez p1, :cond_0

    .line 67
    iget-object p1, v0, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/synology/dsvideo/presenter/HeaderPresenter;->updateTitleTextEllipsize(Landroid/widget/TextView;Z)V

    goto :goto_0

    .line 69
    :cond_0
    iget-object p1, v0, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/synology/dsvideo/presenter/HeaderPresenter;->updateTitleTextEllipsize(Landroid/widget/TextView;Z)V

    :goto_0
    return-void
.end method

.method public onUnbindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)V
    .locals 2

    .line 55
    check-cast p1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/synology/dsvideo/presenter/HeaderPresenter;->setSelectLevel(Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;F)V

    .line 57
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    iget-object p1, p1, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected updateTitleTextEllipsize(Landroid/widget/TextView;Z)V
    .locals 1

    if-eqz p2, :cond_0

    .line 74
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 75
    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 76
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-void
.end method
