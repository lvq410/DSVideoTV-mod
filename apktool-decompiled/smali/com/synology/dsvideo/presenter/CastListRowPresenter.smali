.class public Lcom/synology/dsvideo/presenter/CastListRowPresenter;
.super Landroid/support/v17/leanback/widget/ListRowPresenter;
.source "CastListRowPresenter.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    const/4 v0, 0x0

    .line 13
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/presenter/CastListRowPresenter;->setShadowEnabled(Z)V

    return-void
.end method


# virtual methods
.method public isUsingDefaultListSelectEffect()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onSelectLevelChanged(Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;)V
    .locals 2

    .line 21
    invoke-super {p0, p1}, Landroid/support/v17/leanback/widget/ListRowPresenter;->onSelectLevelChanged(Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;)V

    .line 22
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;->getSelectLevel()F

    move-result v0

    const v1, 0x3ecccccd    # 0.4f

    mul-float v0, v0, v1

    const v1, 0x3f19999a    # 0.6f

    add-float/2addr v0, v1

    .line 23
    iget-object p1, p1, Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;->view:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
