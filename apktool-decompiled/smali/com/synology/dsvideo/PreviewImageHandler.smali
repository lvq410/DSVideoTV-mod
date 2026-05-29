.class public Lcom/synology/dsvideo/PreviewImageHandler;
.super Ljava/lang/Object;
.source "PreviewImageHandler.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mPreviewUrls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/synology/dsvideo/PreviewImageHandler;->mContext:Landroid/content/Context;

    .line 22
    iput-object p2, p0, Lcom/synology/dsvideo/PreviewImageHandler;->mPreviewUrls:Ljava/util/List;

    return-void
.end method

.method private loadPreviewImage([Landroid/widget/ImageView;)V
    .locals 5

    const/4 v0, 0x0

    .line 137
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 138
    iget-object v1, p0, Lcom/synology/dsvideo/PreviewImageHandler;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PreviewImageHandler;->mPreviewUrls:Ljava/util/List;

    .line 139
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    new-instance v2, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v2}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 140
    invoke-virtual {v2}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    new-instance v2, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v2}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v3, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 141
    invoke-virtual {v2, v3}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    new-instance v2, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v2}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v4, -0x1000000

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 142
    invoke-virtual {v2, v3}, Lcom/bumptech/glide/request/RequestOptions;->placeholder(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    aget-object v2, p1, v0

    .line 143
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public hasPreview()Z
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/synology/dsvideo/PreviewImageHandler;->mPreviewUrls:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setPreviewImage(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;II)V
    .locals 6

    .line 38
    invoke-virtual {p0}, Lcom/synology/dsvideo/PreviewImageHandler;->hasPreview()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/PreviewImageHandler;->mPreviewUrls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eq v0, v1, :cond_3

    const/4 v4, 0x2

    if-eq v0, v4, :cond_2

    const/4 v5, 0x3

    if-eq v0, v5, :cond_1

    .line 105
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 106
    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 107
    invoke-virtual {p3, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 108
    invoke-virtual {p4, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 110
    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 111
    div-int/2addr p5, v4

    iput p5, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 112
    div-int/2addr p6, v4

    iput p6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 113
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    invoke-virtual {p2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 116
    iput p5, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 117
    iput p6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 118
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    invoke-virtual {p3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 121
    iput p5, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 122
    iput p6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 123
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    invoke-virtual {p4}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 126
    iput p5, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 127
    iput p6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 128
    invoke-virtual {p4, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p5, 0x4

    new-array p5, p5, [Landroid/widget/ImageView;

    aput-object p1, p5, v3

    aput-object p2, p5, v1

    aput-object p3, p5, v4

    aput-object p4, p5, v5

    .line 131
    invoke-direct {p0, p5}, Lcom/synology/dsvideo/PreviewImageHandler;->loadPreviewImage([Landroid/widget/ImageView;)V

    goto/16 :goto_0

    .line 79
    :cond_1
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 80
    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 81
    invoke-virtual {p3, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 82
    invoke-virtual {p4, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 84
    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 85
    iput p5, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 86
    div-int/2addr p6, v4

    iput p6, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 87
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    invoke-virtual {p3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 90
    div-int/2addr p5, v4

    iput p5, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 91
    iput p6, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 92
    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    invoke-virtual {p4}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 95
    iput p5, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 96
    iput p6, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 97
    invoke-virtual {p4, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-array p2, v5, [Landroid/widget/ImageView;

    aput-object p1, p2, v3

    aput-object p3, p2, v1

    aput-object p4, p2, v4

    .line 100
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/PreviewImageHandler;->loadPreviewImage([Landroid/widget/ImageView;)V

    goto :goto_0

    .line 59
    :cond_2
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 60
    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 61
    invoke-virtual {p3, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 62
    invoke-virtual {p4, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 64
    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 65
    iput p5, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 66
    div-int/2addr p6, v4

    iput p6, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 67
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    invoke-virtual {p3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 70
    iput p5, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 71
    iput p6, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 72
    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-array p2, v4, [Landroid/widget/ImageView;

    aput-object p1, p2, v3

    aput-object p3, p2, v1

    .line 75
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/PreviewImageHandler;->loadPreviewImage([Landroid/widget/ImageView;)V

    goto :goto_0

    .line 44
    :cond_3
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 45
    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 46
    invoke-virtual {p3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 47
    invoke-virtual {p4, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 49
    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 50
    iput p5, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 51
    iput p6, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 52
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-array p2, v1, [Landroid/widget/ImageView;

    aput-object p1, p2, v3

    .line 55
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/PreviewImageHandler;->loadPreviewImage([Landroid/widget/ImageView;)V

    :goto_0
    return-void
.end method
