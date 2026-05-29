.class public Lcom/synology/dsvideo/ui/widget/TabHost;
.super Landroid/widget/FrameLayout;
.source "TabHost.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;,
        Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;,
        Lcom/synology/dsvideo/ui/widget/TabHost$OnTabSelectedListener;
    }
.end annotation


# instance fields
.field private mBottomLine:Landroid/view/View;

.field private mBottomLineWidthNormal:I

.field private mBottomLineWidthSelected:I

.field private mOnTabClickChangeListener:Landroid/view/View$OnClickListener;

.field private mOnTabFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

.field private mOnTabSelectedListener:Lcom/synology/dsvideo/ui/widget/TabHost$OnTabSelectedListener;

.field private mSelectedPosition:I

.field private mTabContainer:Landroid/widget/LinearLayout;

.field private mTabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/ui/widget/Tab;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 29
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v0, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

    .line 25
    new-instance v0, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabClickChangeListener:Landroid/view/View$OnClickListener;

    .line 30
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 24
    new-instance p2, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

    .line 25
    new-instance p2, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;

    invoke-direct {p2, p0, v0}, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabClickChangeListener:Landroid/view/View$OnClickListener;

    .line 35
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 24
    new-instance p2, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

    .line 25
    new-instance p2, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;

    invoke-direct {p2, p0, p3}, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabClickChangeListener:Landroid/view/View$OnClickListener;

    .line 40
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 24
    new-instance p2, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

    .line 25
    new-instance p2, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;

    invoke-direct {p2, p0, p3}, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabClickChangeListener:Landroid/view/View$OnClickListener;

    .line 45
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/widget/TabHost;)Ljava/util/List;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    return-object p0
.end method

.method private drawBolderBottomLine(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 135
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLine:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLineWidthSelected:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_0

    .line 137
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLine:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLineWidthNormal:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :goto_0
    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 49
    new-instance v0, Lcom/synology/dsvideo/ui/widget/TabHost$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost$1;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 69
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    .line 72
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLine:Landroid/view/View;

    .line 73
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/TabHost;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f060095

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 74
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/TabHost;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0701a2

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLineWidthNormal:I

    .line 75
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/TabHost;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0701a3

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLineWidthSelected:I

    .line 77
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLineWidthNormal:I

    const/4 v1, -0x1

    invoke-direct {p1, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x50

    .line 78
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 79
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLine:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLine:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->addView(Landroid/view/View;)V

    .line 82
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->addView(Landroid/view/View;)V

    .line 84
    iput v1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    return-void
.end method


# virtual methods
.method public addTab(Lcom/synology/dsvideo/ui/widget/Tab;)V
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabClickChangeListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/Tab;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/Tab;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method public focusSearch(Landroid/view/View;I)Landroid/view/View;
    .locals 2

    .line 123
    instance-of v0, p1, Lcom/synology/dsvideo/ui/widget/Tab;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    .line 124
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 125
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLine:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mBottomLineWidthSelected:I

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 126
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    iget p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    return-object p1

    .line 128
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    .line 129
    instance-of p2, p1, Lcom/synology/dsvideo/ui/widget/Tab;

    invoke-direct {p0, p2}, Lcom/synology/dsvideo/ui/widget/TabHost;->drawBolderBottomLine(Z)V

    return-object p1
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .locals 2

    const/16 v0, 0x82

    if-ne p1, v0, :cond_0

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/16 v1, 0x21

    if-eq p1, v1, :cond_1

    if-ne p1, v0, :cond_2

    .line 147
    :cond_1
    iget v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 148
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/ui/widget/Tab;

    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/ui/widget/Tab;->requestFocus(ILandroid/graphics/Rect;)Z

    const/4 p1, 0x1

    return p1

    .line 152
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 88
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public selectTab(I)Lcom/synology/dsvideo/ui/widget/Tab;
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    if-ltz p1, :cond_2

    .line 104
    iget v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    if-ltz v0, :cond_0

    .line 105
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/ui/widget/Tab;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/ui/widget/Tab;->setSelected(Z)V

    .line 107
    :cond_0
    iget v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    .line 108
    iput p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    .line 109
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mTabs:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/ui/widget/Tab;

    const/4 v1, 0x1

    .line 110
    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/ui/widget/Tab;->setSelected(Z)V

    .line 111
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/ui/widget/TabHost;->drawBolderBottomLine(Z)V

    .line 112
    iget v1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mSelectedPosition:I

    if-eq v0, v1, :cond_1

    .line 113
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabSelectedListener:Lcom/synology/dsvideo/ui/widget/TabHost$OnTabSelectedListener;

    if-eqz v0, :cond_1

    .line 114
    invoke-interface {v0, p1, v1}, Lcom/synology/dsvideo/ui/widget/TabHost$OnTabSelectedListener;->onTabSelected(Lcom/synology/dsvideo/ui/widget/Tab;I)V

    :cond_1
    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public setOnTabSelectedListener(Lcom/synology/dsvideo/ui/widget/TabHost$OnTabSelectedListener;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost;->mOnTabSelectedListener:Lcom/synology/dsvideo/ui/widget/TabHost$OnTabSelectedListener;

    return-void
.end method
