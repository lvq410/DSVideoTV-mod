.class Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;
.super Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;
.source "CustomRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)V
    .locals 0

    .line 379
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-direct {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAddPresenter(Landroid/support/v17/leanback/widget/Presenter;I)V
    .locals 1

    .line 382
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 383
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;->onAddPresenter(Landroid/support/v17/leanback/widget/Presenter;I)V

    :cond_0
    return-void
.end method

.method public onAttachedToWindow(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 3

    .line 414
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$400(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Z

    move-result v0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$500(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;Z)V

    .line 415
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/RowPresenter;

    .line 416
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/RowPresenter;->getRowViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object v1

    .line 417
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$600(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/BaseOnItemViewSelectedListener;)V

    .line 418
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$700(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/BaseOnItemViewClickedListener;)V

    .line 419
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$800(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/RowPresenter;->setEntranceTransitionState(Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Z)V

    .line 420
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 421
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;->onAttachedToWindow(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    :cond_0
    return-void
.end method

.method public onBind(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 1

    .line 438
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 439
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;->onBind(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 4

    .line 389
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 392
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setClipChildren(Z)V

    .line 394
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$100(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    .line 395
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$202(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Z)Z

    .line 396
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$RowViewHolderExtra;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-direct {v0, v3, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$RowViewHolderExtra;-><init>(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->setExtraObject(Ljava/lang/Object;)V

    .line 400
    invoke-static {p1, v1, v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$300(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;ZZ)V

    .line 401
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 402
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;->onCreate(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    :cond_1
    return-void
.end method

.method public onDetachedFromWindow(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 3

    .line 427
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$900(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 428
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$900(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$300(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;ZZ)V

    .line 429
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$902(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    .line 431
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 432
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;->onDetachedFromWindow(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    :cond_1
    return-void
.end method

.method public onUnbind(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 445
    invoke-static {p1, v0, v1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$300(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;ZZ)V

    .line 446
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 447
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;->onUnbind(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    :cond_0
    return-void
.end method
