.class Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$2;
.super Ljava/lang/Object;
.source "CustomPlaybackControlGlue.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 3

    .line 201
    instance-of v0, p2, Landroid/support/v17/leanback/widget/Action;

    if-eqz v0, :cond_0

    .line 202
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;

    move-object v1, p2

    check-cast v1, Landroid/support/v17/leanback/widget/Action;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->access$100(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;Landroid/support/v17/leanback/widget/Action;Landroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 204
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->access$200(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 205
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->access$200(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/support/v17/leanback/widget/OnItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 195
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$2;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
