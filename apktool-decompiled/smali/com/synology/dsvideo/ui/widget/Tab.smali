.class public Lcom/synology/dsvideo/ui/widget/Tab;
.super Landroid/widget/TextView;
.source "Tab.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/widget/Tab$FocusSearchListener;
    }
.end annotation


# instance fields
.field mFocusSearchListener:Lcom/synology/dsvideo/ui/widget/Tab$FocusSearchListener;

.field mNormalTextColor:I

.field mNormalTextSize:F

.field mSelectedTextColor:I

.field mSelectedTextSize:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 26
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 36
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 41
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->init()V

    return-void
.end method

.method private init()V
    .locals 2

    const/4 v0, 0x1

    .line 45
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/Tab;->setFocusable(Z)V

    .line 46
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/Tab;->setFocusableInTouchMode(Z)V

    .line 47
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701a4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mNormalTextSize:F

    .line 48
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701a5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mSelectedTextSize:F

    .line 49
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600b9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mNormalTextColor:I

    .line 50
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600bd

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mSelectedTextColor:I

    .line 52
    iget v0, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mNormalTextColor:I

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/Tab;->setTextColor(I)V

    const/4 v0, 0x0

    .line 53
    iget v1, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mNormalTextSize:F

    invoke-virtual {p0, v0, v1}, Lcom/synology/dsvideo/ui/widget/Tab;->setTextSize(IF)V

    .line 54
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/Tab;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0800ee

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/Tab;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 0

    .line 59
    invoke-super {p0, p1, p2, p3}, Landroid/widget/TextView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    if-eqz p1, :cond_0

    .line 62
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/widget/Tab;->setTypeface(Landroid/graphics/Typeface;)V

    .line 63
    iget p1, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mSelectedTextColor:I

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/widget/Tab;->setTextColor(I)V

    goto :goto_0

    .line 66
    :cond_0
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/widget/Tab;->setTypeface(Landroid/graphics/Typeface;)V

    .line 67
    iget p1, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mNormalTextColor:I

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/widget/Tab;->setTextColor(I)V

    :goto_0
    return-void
.end method

.method public setFocusSearchListener(Lcom/synology/dsvideo/ui/widget/Tab$FocusSearchListener;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/Tab;->mFocusSearchListener:Lcom/synology/dsvideo/ui/widget/Tab$FocusSearchListener;

    return-void
.end method
