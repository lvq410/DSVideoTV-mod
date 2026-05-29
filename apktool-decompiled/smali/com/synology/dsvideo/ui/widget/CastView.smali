.class public Lcom/synology/dsvideo/ui/widget/CastView;
.super Landroid/widget/LinearLayout;
.source "CastView.java"


# instance fields
.field private mNameView:Landroid/widget/TextView;

.field mTextColorNormal:I

.field mTextColorSelected:I

.field mTitleBGDrawableNormal:Landroid/graphics/drawable/Drawable;

.field mTitleBGDrawableSelected:Landroid/graphics/drawable/Drawable;

.field private mTitleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/ui/widget/CastView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, p2, v0}, Lcom/synology/dsvideo/ui/widget/CastView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/synology/dsvideo/ui/widget/CastView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 36
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/CastView;->buildCastCardView()V

    return-void
.end method

.method private applySelectedState(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 70
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleBGDrawableSelected:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 71
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleView:Landroid/widget/TextView;

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTextColorSelected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mNameView:Landroid/widget/TextView;

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTextColorSelected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 74
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleBGDrawableNormal:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 75
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleView:Landroid/widget/TextView;

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTextColorNormal:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 76
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mNameView:Landroid/widget/TextView;

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTextColorNormal:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    return-void
.end method

.method private buildCastCardView()V
    .locals 2

    const/4 v0, 0x1

    .line 40
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/CastView;->setOrientation(I)V

    .line 41
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/CastView;->setFocusable(Z)V

    .line 42
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/CastView;->setFocusableInTouchMode(Z)V

    .line 44
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CastView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0027

    .line 45
    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a0179

    .line 46
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/CastView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleView:Landroid/widget/TextView;

    const v0, 0x7f0a0107

    .line 47
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/CastView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mNameView:Landroid/widget/TextView;

    .line 49
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CastView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08005f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleBGDrawableNormal:Landroid/graphics/drawable/Drawable;

    .line 50
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CastView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080060

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleBGDrawableSelected:Landroid/graphics/drawable/Drawable;

    .line 51
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CastView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060033

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTextColorNormal:I

    .line 52
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CastView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600bd

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTextColorSelected:I

    .line 55
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleBGDrawableNormal:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleView:Landroid/widget/TextView;

    iget v1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTextColorNormal:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 57
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mNameView:Landroid/widget/TextView;

    iget v1, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTextColorNormal:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public setName(Ljava/lang/String;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mNameView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setSelected(Z)V
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CastView;->isSelected()Z

    move-result v0

    if-eq p1, v0, :cond_0

    .line 63
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 64
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/CastView;->isSelected()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/widget/CastView;->applySelectedState(Z)V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CastView;->mTitleView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
