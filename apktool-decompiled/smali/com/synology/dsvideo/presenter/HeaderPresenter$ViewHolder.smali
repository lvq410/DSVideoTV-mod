.class public Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;
.super Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;
.source "HeaderPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/presenter/HeaderPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ViewHolder"
.end annotation


# instance fields
.field mIcon:Landroid/widget/ImageView;

.field mTitle:Landroid/widget/TextView;

.field mUnselectAlpha:F


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 85
    invoke-direct {p0, p1}, Landroid/support/v17/leanback/widget/RowHeaderPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a00b8

    .line 86
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    const v0, 0x7f0a0179

    .line 87
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/synology/dsvideo/presenter/HeaderPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    return-void
.end method
