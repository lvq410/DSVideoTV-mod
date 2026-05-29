.class public Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
.super Landroid/support/v17/leanback/widget/BaseCardView;
.source "CustomImageCardView.java"


# static fields
.field public static final CARD_TYPE_FLAG_CONTENT:I = 0x2

.field public static final CARD_TYPE_FLAG_ICON_LEFT:I = 0x8

.field public static final CARD_TYPE_FLAG_ICON_RIGHT:I = 0x4

.field public static final CARD_TYPE_FLAG_IMAGE_ONLY:I = 0x0

.field public static final CARD_TYPE_FLAG_TITLE:I = 0x1


# instance fields
.field private mAttachedToWindow:Z

.field private mBadgeImage:Landroid/widget/ImageView;

.field private mContentView:Landroid/widget/TextView;

.field private mImageView:Landroid/widget/ImageView;

.field private mInfoArea:Landroid/view/ViewGroup;

.field private mLastWatchedView:Landroid/view/View;

.field private mTitleView:Landroid/widget/TextView;

.field private mUnwatchedImage:Landroid/view/View;

.field private mWatchRatioBar:Landroid/view/View;

.field private mWatchRatioField:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 289
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 152
    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-direct {v0, p1, p2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x7f040105

    .line 293
    invoke-direct {p0, p1, p2, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 156
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v17/leanback/widget/BaseCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p1, 0x7f1101ea

    .line 157
    invoke-direct {p0, p2, p3, p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->buildImageCardView(Landroid/util/AttributeSet;II)V

    return-void
.end method

.method private buildImageCardView(Landroid/util/AttributeSet;II)V
    .locals 7

    const/4 v0, 0x1

    .line 162
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setFocusable(Z)V

    .line 163
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setFocusableInTouchMode(Z)V

    .line 165
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 166
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getLayoutResId()I

    move-result v2

    invoke-virtual {v1, v2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 167
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/synology/dsvideo/R$styleable;->lbImageCardView:[I

    invoke-virtual {v2, p1, v3, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    .line 170
    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    if-nez p3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    and-int/lit8 v3, p3, 0x1

    if-ne v3, v0, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    and-int/lit8 v4, p3, 0x2

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    and-int/lit8 v5, p3, 0x4

    const/4 v6, 0x4

    if-ne v5, v6, :cond_3

    const/4 v5, 0x1

    goto :goto_3

    :cond_3
    const/4 v5, 0x0

    :goto_3
    const/16 v6, 0x8

    if-nez v5, :cond_4

    and-int/2addr p3, v6

    if-ne p3, v6, :cond_4

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    const p3, 0x7f0a00f7

    .line 179
    invoke-virtual {p0, p3}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    const p3, 0x7f0a0193

    .line 181
    invoke-virtual {p0, p3}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mWatchRatioField:Landroid/view/View;

    const p3, 0x7f0a0192

    .line 182
    invoke-virtual {p0, p3}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mWatchRatioBar:Landroid/view/View;

    const p3, 0x7f0a00c2

    .line 184
    invoke-virtual {p0, p3}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/view/ViewGroup;

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    if-eqz v2, :cond_5

    .line 186
    invoke-virtual {p0, p3}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->removeView(Landroid/view/View;)V

    .line 187
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :cond_5
    if-eqz v3, :cond_6

    const v2, 0x7f0c005c

    .line 192
    invoke-virtual {v1, v2, p3, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mTitleView:Landroid/widget/TextView;

    .line 194
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_6
    const p3, 0x7f0c003d

    .line 197
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v1, p3, v2, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mUnwatchedImage:Landroid/view/View;

    .line 199
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 200
    iget-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mUnwatchedImage:Landroid/view/View;

    invoke-virtual {p3, v6}, Landroid/view/View;->setVisibility(I)V

    const p3, 0x7f0c003c

    .line 202
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v1, p3, v2, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mLastWatchedView:Landroid/view/View;

    .line 204
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 205
    iget-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mLastWatchedView:Landroid/view/View;

    invoke-virtual {p3, v6}, Landroid/view/View;->setVisibility(I)V

    if-eqz v4, :cond_7

    const p3, 0x7f0c005b

    .line 208
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v1, p3, v2, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mContentView:Landroid/widget/TextView;

    .line 210
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_7
    if-nez v5, :cond_8

    if-eqz v0, :cond_a

    :cond_8
    if-eqz v0, :cond_9

    const p3, 0x7f0c0059

    goto :goto_5

    :cond_9
    const p3, 0x7f0c005a

    .line 218
    :goto_5
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v1, p3, v2, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    .line 219
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    invoke-virtual {v1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_a
    const/16 p3, 0x11

    const/16 v1, 0x10

    if-eqz v3, :cond_c

    if-nez v4, :cond_c

    .line 223
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    if-eqz v2, :cond_c

    .line 224
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mTitleView:Landroid/widget/TextView;

    .line 225
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v0, :cond_b

    .line 228
    iget-object v5, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/widget/ImageView;->getId()I

    move-result v5

    invoke-virtual {v2, p3, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_6

    .line 230
    :cond_b
    iget-object v5, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/widget/ImageView;->getId()I

    move-result v5

    invoke-virtual {v2, v1, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 232
    :goto_6
    iget-object v5, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mTitleView:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    :cond_c
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mLastWatchedView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v5, 0xc

    .line 237
    invoke-virtual {v2, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v5, 0x15

    .line 238
    invoke-virtual {v2, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 239
    iget-object v5, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mLastWatchedView:Landroid/view/View;

    invoke-virtual {v5, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v4, :cond_f

    .line 243
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mContentView:Landroid/widget/TextView;

    .line 244
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-nez v3, :cond_d

    const/16 v5, 0xa

    .line 246
    invoke-virtual {v2, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :cond_d
    if-eqz v0, :cond_e

    .line 250
    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    const/16 v0, 0x14

    .line 251
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    .line 252
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v2, p3, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 254
    :cond_e
    iget-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mContentView:Landroid/widget/TextView;

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    :cond_f
    iget-object p3, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    if-eqz p3, :cond_12

    .line 259
    invoke-virtual {p3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v4, :cond_10

    .line 261
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mContentView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v0

    invoke-virtual {p3, v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_7

    :cond_10
    if-eqz v3, :cond_11

    .line 263
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mTitleView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v0

    invoke-virtual {p3, v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 265
    :cond_11
    :goto_7
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    :cond_12
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_13

    .line 276
    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setInfoAreaBackground(Landroid/graphics/drawable/Drawable;)V

    .line 282
    :cond_13
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    if-eqz p2, :cond_14

    invoke-virtual {p2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-nez p2, :cond_14

    .line 283
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    invoke-virtual {p2, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 285
    :cond_14
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private fadeIn()V
    .locals 3

    .line 506
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 507
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mAttachedToWindow:Z

    if-eqz v0, :cond_0

    .line 508
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    .line 509
    invoke-virtual {v1}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/high16 v2, 0x10e0000

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v1, v1

    .line 508
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    :cond_0
    return-void
.end method


# virtual methods
.method public getBadgeImage()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 502
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getContentText()Ljava/lang/CharSequence;
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mContentView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 476
    :cond_0
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public getInfoAreaBackground()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 409
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 410
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLastWatchedImage()Landroid/view/View;
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mLastWatchedView:Landroid/view/View;

    return-object v0
.end method

.method public getLayoutResId()I
    .locals 1

    const v0, 0x7f0c003b

    return v0
.end method

.method public getMainImage()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 398
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 402
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public final getMainImageView()Landroid/widget/ImageView;
    .locals 1

    .line 304
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getTitleText()Ljava/lang/CharSequence;
    .locals 1

    .line 447
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mTitleView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 451
    :cond_0
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public getTitleView()Landroid/widget/TextView;
    .locals 1

    .line 455
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mTitleView:Landroid/widget/TextView;

    return-object v0
.end method

.method public getUnwatchedImage()Landroid/view/View;
    .locals 1

    .line 316
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mUnwatchedImage:Landroid/view/View;

    return-object v0
.end method

.method public getWatchRatioBar()Landroid/view/View;
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mWatchRatioBar:Landroid/view/View;

    return-object v0
.end method

.method public getWatchRatioField()Landroid/view/View;
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mWatchRatioField:Landroid/view/View;

    return-object v0
.end method

.method public hasOverlappingRendering()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 520
    invoke-super {p0}, Landroid/support/v17/leanback/widget/BaseCardView;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 521
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mAttachedToWindow:Z

    .line 522
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 523
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->fadeIn()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    const/4 v0, 0x0

    .line 529
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mAttachedToWindow:Z

    .line 530
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 531
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 532
    invoke-super {p0}, Landroid/support/v17/leanback/widget/BaseCardView;->onDetachedFromWindow()V

    return-void
.end method

.method public setBadgeImage(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 483
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 486
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_1

    .line 488
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 490
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mBadgeImage:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setContentText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 462
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mContentView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 465
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setInfoAreaBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 419
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 420
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setInfoAreaBackgroundColor(I)V
    .locals 1

    .line 428
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mInfoArea:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 429
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public setMainImage(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    const/4 v0, 0x1

    .line 345
    invoke-virtual {p0, p1, v0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setMainImage(Landroid/graphics/drawable/Drawable;Z)V

    return-void
.end method

.method public setMainImage(Landroid/graphics/drawable/Drawable;Z)V
    .locals 2

    .line 352
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 356
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x3f800000    # 1.0f

    if-nez p1, :cond_1

    .line 358
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 359
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 360
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 362
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz p2, :cond_2

    .line 364
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->fadeIn()V

    goto :goto_0

    .line 366
    :cond_2
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 367
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method public setMainImageAdjustViewBounds(Z)V
    .locals 1

    .line 327
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 328
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    :cond_0
    return-void
.end method

.method public setMainImageDimensions(II)V
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 377
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 378
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 379
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setMainImageScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    .line 336
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 337
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :cond_0
    return-void
.end method

.method public setTitleText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 437
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mTitleView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 440
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setWatchRatioBarWidth(I)V
    .locals 1

    .line 389
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mWatchRatioBar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 390
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 391
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mWatchRatioBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setWatchRatioFieldWidth(I)V
    .locals 1

    .line 383
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mWatchRatioField:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 384
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 385
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->mWatchRatioField:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
