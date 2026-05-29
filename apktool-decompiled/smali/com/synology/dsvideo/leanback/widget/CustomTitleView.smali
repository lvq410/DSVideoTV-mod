.class public Lcom/synology/dsvideo/leanback/widget/CustomTitleView;
.super Landroid/widget/RelativeLayout;
.source "CustomTitleView.java"


# instance fields
.field private mBadgeView:Landroid/widget/ImageView;

.field private mFilterOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

.field private mRefreshOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

.field private mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

.field private mTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x7f04004b

    .line 46
    invoke-direct {p0, p1, p2, v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 50
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 52
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c0029

    .line 53
    invoke-virtual {p2, p3, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const p3, 0x7f0a017b

    .line 55
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mBadgeView:Landroid/widget/ImageView;

    const p3, 0x7f0a017e

    .line 56
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mTextView:Landroid/widget/TextView;

    const v0, 0x7f0a017c

    .line 57
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/SearchOrbView;

    iput-object v1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    const v1, 0x7f0a0090

    .line 58
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/SearchOrbView;

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mFilterOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    const v2, 0x7f0a0134

    .line 59
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/SearchOrbView;

    iput-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mRefreshOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    .line 61
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mFilterOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    const v2, 0x7f08007e

    invoke-virtual {p1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbIcon(Landroid/graphics/drawable/Drawable;)V

    .line 62
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mRefreshOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    const v2, 0x7f080087

    invoke-virtual {p1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbIcon(Landroid/graphics/drawable/Drawable;)V

    .line 65
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mTextView:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v2, 0x19

    .line 66
    invoke-static {p1, v2}, Lcom/synology/dsvideo/Utils;->convertDpToPixel(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    const/16 v2, 0xf

    .line 67
    invoke-virtual {p2, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v3, 0x15

    .line 68
    invoke-virtual {p2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 70
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mBadgeView:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v3, 0xc

    .line 71
    invoke-static {p1, v3}, Lcom/synology/dsvideo/Utils;->convertDpToPixel(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    .line 72
    invoke-virtual {p2, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/4 v2, 0x0

    .line 73
    invoke-virtual {p2, v2, p3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 75
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mFilterOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/SearchOrbView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 p3, 0x12

    .line 76
    invoke-static {p1, p3}, Lcom/synology/dsvideo/Utils;->convertDpToPixel(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    const/4 v3, 0x1

    .line 77
    invoke-virtual {p2, v3, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 79
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mRefreshOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/SearchOrbView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 80
    invoke-static {p1, p3}, Lcom/synology/dsvideo/Utils;->convertDpToPixel(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 81
    invoke-virtual {p2, v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 83
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setClipToPadding(Z)V

    .line 84
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setClipChildren(Z)V

    return-void
.end method


# virtual methods
.method public enableAnimation(Z)V
    .locals 4

    .line 174
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/SearchOrbView;->hasFocus()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Landroid/support/v17/leanback/widget/SearchOrbView;->enableOrbColorAnimation(Z)V

    .line 175
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mFilterOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    if-eqz p1, :cond_1

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/SearchOrbView;->hasFocus()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v0, v3}, Landroid/support/v17/leanback/widget/SearchOrbView;->enableOrbColorAnimation(Z)V

    .line 176
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mRefreshOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->enableOrbColorAnimation(Z)V

    return-void
.end method

.method public getBadgeDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mBadgeView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getSearchAffordanceColors()Landroid/support/v17/leanback/widget/SearchOrbView$Colors;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/SearchOrbView;->getOrbColors()Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    move-result-object v0

    return-object v0
.end method

.method public getSearchAffordanceView()Landroid/support/v17/leanback/widget/SearchOrbView;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    return-object v0
.end method

.method public getTextView()Landroid/widget/TextView;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public setBadgeDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mBadgeView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_0

    .line 117
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mBadgeView:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 120
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mBadgeView:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setOnFilterClickedListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mFilterOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOnOrbClickedListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnRefreshClickedListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mRefreshOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOnOrbClickedListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnSearchClickedListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOnOrbClickedListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setSearchAffordanceColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mSearchOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    .line 159
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mFilterOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    .line 160
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mRefreshOrbView:Landroid/support/v17/leanback/widget/SearchOrbView;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 93
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mTextView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 95
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->mTextView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method
