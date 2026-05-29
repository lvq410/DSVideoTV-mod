.class public Lcom/synology/dsvideo/ui/IconHeaderItemPresenter;
.super Landroid/support/v17/leanback/widget/RowHeaderPresenter;
.source "IconHeaderItemPresenter.java"


# instance fields
.field private mUnselectedAlpha:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/RowHeaderPresenter;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 4

    .line 38
    check-cast p2, Landroid/support/v17/leanback/widget/PageRow;

    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/PageRow;->getHeaderItem()Landroid/support/v17/leanback/widget/HeaderItem;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/DrawerItem;

    .line 39
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    const/4 v0, 0x1

    .line 40
    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    const v0, 0x7f0a00b0

    .line 42
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 43
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/DrawerItem;->getIconRes()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 44
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0a00b1

    .line 46
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 47
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/DrawerItem;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
    .locals 0

    .line 20
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/IconHeaderItemPresenter;->onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;
    .locals 3

    .line 25
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090001

    const/4 v2, 0x1

    .line 26
    invoke-virtual {v0, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/ui/IconHeaderItemPresenter;->mUnselectedAlpha:F

    .line 27
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "layout_inflater"

    .line 28
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    const v0, 0x7f0c003a

    const/4 v1, 0x0

    .line 30
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 31
    iget v0, p0, Lcom/synology/dsvideo/ui/IconHeaderItemPresenter;->mUnselectedAlpha:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 33
    new-instance v0, Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;

    invoke-direct {v0, p1}, Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method protected onSelectLevelChanged(Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;)V
    .locals 4

    .line 59
    iget-object v0, p1, Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;->view:Landroid/view/View;

    iget v1, p0, Lcom/synology/dsvideo/ui/IconHeaderItemPresenter;->mUnselectedAlpha:F

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;->getSelectLevel()F

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p0, Lcom/synology/dsvideo/ui/IconHeaderItemPresenter;->mUnselectedAlpha:F

    sub-float/2addr v2, v3

    mul-float p1, p1, v2

    add-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public onUnbindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)V
    .locals 0

    return-void
.end method
