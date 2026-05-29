.class public Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;
.super Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
.source "PreviewImageCardView.java"


# instance fields
.field private mPreview1:Landroid/widget/ImageView;

.field private mPreview2:Landroid/widget/ImageView;

.field private mPreview3:Landroid/widget/ImageView;

.field private mPreview4:Landroid/widget/ImageView;

.field private mPreviewLayout:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x7f040105

    .line 25
    invoke-direct {p0, p1, p2, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 30
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->buildImageCardView()V

    return-void
.end method

.method private buildImageCardView()V
    .locals 2

    const v0, 0x7f0a012a

    .line 34
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreviewLayout:Landroid/view/ViewGroup;

    const v0, 0x7f0a0126

    .line 35
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreview1:Landroid/widget/ImageView;

    const v0, 0x7f0a0127

    .line 36
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreview2:Landroid/widget/ImageView;

    const v0, 0x7f0a0128

    .line 37
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreview3:Landroid/widget/ImageView;

    const v0, 0x7f0a0129

    .line 38
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreview4:Landroid/widget/ImageView;

    .line 39
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreviewLayout:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public getLayoutResId()I
    .locals 1

    const v0, 0x7f0c00a7

    return v0
.end method

.method public getPreview1()Landroid/widget/ImageView;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreview1:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getPreview2()Landroid/widget/ImageView;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreview2:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getPreview3()Landroid/widget/ImageView;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreview3:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getPreview4()Landroid/widget/ImageView;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreview4:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getPreviewLayout()Landroid/view/ViewGroup;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreviewLayout:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public setPreviewDimensions(II)V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreviewLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 49
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 50
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 51
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->mPreviewLayout:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
