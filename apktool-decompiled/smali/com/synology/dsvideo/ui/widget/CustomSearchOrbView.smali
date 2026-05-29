.class public Lcom/synology/dsvideo/ui/widget/CustomSearchOrbView;
.super Landroid/support/v17/leanback/widget/SearchOrbView;
.source "CustomSearchOrbView.java"


# static fields
.field private static final ICON_ALPHA_SELECTED:I = 0xff

.field private static final ICON_ALPHA_UNSELECTED:I = 0x2e


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Landroid/support/v17/leanback/widget/SearchOrbView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v17/leanback/widget/SearchOrbView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 0

    .line 37
    invoke-super {p0, p1, p2, p3}, Landroid/support/v17/leanback/widget/SearchOrbView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    if-eqz p1, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CustomSearchOrbView;->getOrbIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CustomSearchOrbView;->getOrbIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 p2, 0x2e

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_0
    return-void
.end method

.method public setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V
    .locals 1

    .line 31
    invoke-super {p0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    .line 32
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CustomSearchOrbView;->getOrbIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void
.end method

.method public setOrbIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 26
    invoke-super {p0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbIcon(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x2e

    .line 27
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void
.end method
