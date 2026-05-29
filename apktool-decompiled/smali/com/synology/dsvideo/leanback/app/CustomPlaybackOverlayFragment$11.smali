.class Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;
.super Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;
.source "CustomPlaybackOverlayFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;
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

    .line 684
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-direct {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttachedToWindow(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 2

    .line 688
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$500(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$100(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$500(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 690
    :cond_1
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 692
    :cond_2
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPosition()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 693
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$400(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    :cond_3
    return-void
.end method

.method public onBind(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 1

    .line 712
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPosition()I

    move-result v0

    if-nez v0, :cond_0

    .line 713
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$1400(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    :cond_0
    return-void
.end method

.method public onDetachedFromWindow(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 3

    .line 700
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 701
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object v0

    iget-object v0, v0, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 702
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object v0

    instance-of v0, v0, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter$ViewHolder;

    if-eqz v0, :cond_0

    .line 704
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter$ViewHolder;

    iget-object p1, p1, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter$ViewHolder;->mDescriptionViewHolder:Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    if-eqz p1, :cond_0

    .line 706
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method
