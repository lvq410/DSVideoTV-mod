.class Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;
.super Ljava/lang/Object;
.source "CustomPlaybackOverlayFragment.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadOtherRowAnimator()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

.field final synthetic val$listener:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 455
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;->val$listener:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 458
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 461
    :cond_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 462
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;->val$listener:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;

    iget-object v0, v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;->mViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 463
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-virtual {v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildPosition(Landroid/view/View;)I

    move-result v2

    if-lez v2, :cond_1

    .line 464
    invoke-virtual {v1, p1}, Landroid/view/View;->setAlpha(F)V

    .line 465
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$1200(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, p1

    mul-float v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_0

    :cond_2
    return-void
.end method
