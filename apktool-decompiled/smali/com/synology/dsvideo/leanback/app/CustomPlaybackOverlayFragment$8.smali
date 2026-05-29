.class Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$8;
.super Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;
.source "CustomPlaybackOverlayFragment.java"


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


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V
    .locals 0

    .line 440
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$8;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;-><init>()V

    return-void
.end method


# virtual methods
.method getViews(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 443
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$8;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 446
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$8;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 448
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$8;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-virtual {v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 450
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
