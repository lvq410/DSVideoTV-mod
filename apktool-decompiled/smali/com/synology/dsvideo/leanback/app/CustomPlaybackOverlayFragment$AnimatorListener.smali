.class abstract Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;
.super Ljava/lang/Object;
.source "CustomPlaybackOverlayFragment.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "AnimatorListener"
.end annotation


# instance fields
.field mLayerType:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 740
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 741
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mViews:Ljava/util/ArrayList;

    .line 742
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mLayerType:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method abstract getViews(Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    const/4 p1, 0x0

    .line 756
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 757
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mLayerType:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 759
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mLayerType:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 760
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mViews:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 3

    .line 749
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mViews:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->getViews(Ljava/util/ArrayList;)V

    .line 750
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mViews:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 751
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mLayerType:Ljava/util/ArrayList;

    invoke-virtual {v0}, Landroid/view/View;->getLayerType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 752
    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    return-void
.end method
