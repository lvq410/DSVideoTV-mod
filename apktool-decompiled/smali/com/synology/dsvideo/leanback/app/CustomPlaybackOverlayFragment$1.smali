.class Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;
.super Ljava/lang/Object;
.source "CustomPlaybackOverlayFragment.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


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

    .line 131
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 145
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$100(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)I

    move-result p1

    const/4 v0, 0x0

    if-lez p1, :cond_0

    .line 146
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Z)V

    .line 147
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$200(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    .line 148
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$300(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 149
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$300(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;->onFadeInComplete()V

    goto :goto_0

    .line 152
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 154
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    .line 155
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$400(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    .line 157
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$300(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 158
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$300(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;->onFadeOutComplete()V

    .line 161
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$502(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;I)I

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 134
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Z)V

    return-void
.end method
