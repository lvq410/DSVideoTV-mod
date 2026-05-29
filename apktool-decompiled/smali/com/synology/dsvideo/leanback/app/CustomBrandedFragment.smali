.class public Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;
.super Landroid/support/v4/app/Fragment;
.source "CustomBrandedFragment.java"


# static fields
.field private static final TITLE_SHOW:Ljava/lang/String; = "titleShow"


# instance fields
.field private mBadgeDrawable:Landroid/graphics/drawable/Drawable;

.field private mExternalOnFilterClickedListener:Landroid/view/View$OnClickListener;

.field private mExternalOnRefreshClickedListener:Landroid/view/View$OnClickListener;

.field private mExternalOnSearchClickedListener:Landroid/view/View$OnClickListener;

.field private mSearchAffordanceColorSet:Z

.field private mSearchAffordanceColors:Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

.field private mShowingTitle:Z

.field private mTitle:Ljava/lang/String;

.field private mTitleHelper:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

.field private mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mShowingTitle:Z

    return-void
.end method


# virtual methods
.method public getBadgeDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mBadgeDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSearchAffordanceColor()I
    .locals 1

    .line 245
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->getSearchAffordanceColors()Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    move-result-object v0

    iget v0, v0, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;->color:I

    return v0
.end method

.method public getSearchAffordanceColors()Landroid/support/v17/leanback/widget/SearchOrbView$Colors;
    .locals 2

    .line 222
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mSearchAffordanceColorSet:Z

    if-eqz v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mSearchAffordanceColors:Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    return-object v0

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_1

    .line 228
    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->getSearchAffordanceColors()Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    move-result-object v0

    return-object v0

    .line 226
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Fragment views not yet created"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method protected getTitleHelper()Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleHelper:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    return-object v0
.end method

.method getTitleView()Lcom/synology/dsvideo/leanback/widget/CustomTitleView;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    return-object v0
.end method

.method public onDestroyView()V
    .locals 1

    .line 109
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 110
    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleHelper:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 258
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 259
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->enableAnimation(Z)V

    .line 261
    :cond_0
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 266
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    .line 267
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 268
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->enableAnimation(Z)V

    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 92
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "titleShow"

    .line 93
    iget-boolean v1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mShowingTitle:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 250
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onStart()V

    .line 251
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_1

    .line 252
    iget-boolean v1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mShowingTitle:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 98
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    if-eqz p2, :cond_0

    const-string v0, "titleShow"

    .line 100
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mShowingTitle:Z

    .line 102
    :cond_0
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz p2, :cond_1

    instance-of p2, p1, Landroid/view/ViewGroup;

    if-eqz p2, :cond_1

    .line 103
    new-instance p2, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    check-cast p1, Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    invoke-direct {p2, p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;-><init>(Landroid/view/ViewGroup;Lcom/synology/dsvideo/leanback/widget/CustomTitleView;)V

    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleHelper:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    :cond_1
    return-void
.end method

.method public setBadgeDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mBadgeDrawable:Landroid/graphics/drawable/Drawable;

    if-eq v0, p1, :cond_0

    .line 134
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mBadgeDrawable:Landroid/graphics/drawable/Drawable;

    .line 135
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setBadgeDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setOnFilterClickedListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 187
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mExternalOnFilterClickedListener:Landroid/view/View$OnClickListener;

    .line 188
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setOnFilterClickedListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setOnRefreshClickedListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 194
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mExternalOnRefreshClickedListener:Landroid/view/View$OnClickListener;

    .line 195
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setOnRefreshClickedListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setOnSearchClickedListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 180
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mExternalOnSearchClickedListener:Landroid/view/View$OnClickListener;

    .line 181
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    .line 182
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setOnSearchClickedListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setSearchAffordanceColor(I)V
    .locals 1

    .line 238
    new-instance v0, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    invoke-direct {v0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->setSearchAffordanceColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    return-void
.end method

.method public setSearchAffordanceColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V
    .locals 1

    .line 210
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mSearchAffordanceColors:Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    const/4 v0, 0x1

    .line 211
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mSearchAffordanceColorSet:Z

    .line 212
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    .line 213
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setSearchAffordanceColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    :cond_0
    return-void
.end method

.method public setSearchOrbIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    .line 202
    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->getSearchAffordanceView()Landroid/support/v17/leanback/widget/SearchOrbView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbIcon(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 154
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitle:Ljava/lang/String;

    .line 155
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setTitle(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setTitleView(Lcom/synology/dsvideo/leanback/widget/CustomTitleView;)V
    .locals 2

    .line 52
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 54
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleHelper:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    goto :goto_0

    .line 56
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setTitle(Ljava/lang/String;)V

    .line 57
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mBadgeDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setBadgeDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 58
    iget-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mSearchAffordanceColorSet:Z

    if-eqz p1, :cond_1

    .line 59
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mSearchAffordanceColors:Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setSearchAffordanceColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    .line 61
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mExternalOnSearchClickedListener:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_2

    .line 62
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setOnSearchClickedListener(Landroid/view/View$OnClickListener;)V

    .line 64
    :cond_2
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mExternalOnFilterClickedListener:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_3

    .line 65
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setOnFilterClickedListener(Landroid/view/View$OnClickListener;)V

    .line 67
    :cond_3
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mExternalOnRefreshClickedListener:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_4

    .line 68
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->setOnRefreshClickedListener(Landroid/view/View$OnClickListener;)V

    .line 70
    :cond_4
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->getView()Landroid/view/View;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_5

    .line 71
    new-instance p1, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleView:Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    invoke-direct {p1, v0, v1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;-><init>(Landroid/view/ViewGroup;Lcom/synology/dsvideo/leanback/widget/CustomTitleView;)V

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleHelper:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    :cond_5
    :goto_0
    return-void
.end method

.method public showTitle(Z)V
    .locals 1

    .line 118
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mShowingTitle:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 121
    :cond_0
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mShowingTitle:Z

    .line 122
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->mTitleHelper:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    if-eqz v0, :cond_1

    .line 123
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->showTitle(Z)V

    :cond_1
    return-void
.end method
