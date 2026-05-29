.class final Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;
.super Ljava/lang/Object;
.source "CollectionGirdFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/CollectionGirdFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewClickedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Lcom/synology/dsvideo/ui/CollectionGirdFragment$1;)V
    .locals 0

    .line 244
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 0

    .line 248
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    .line 249
    instance-of p3, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p3, :cond_0

    .line 250
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 251
    iget-object p3, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-static {p3, p1, p2}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$400(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V

    goto :goto_0

    .line 252
    :cond_0
    instance-of p1, p2, Lcom/synology/dsvideo/model/vo/Collection;

    if-eqz p1, :cond_1

    .line 253
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    check-cast p2, Lcom/synology/dsvideo/model/vo/Collection;

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$502(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Lcom/synology/dsvideo/model/vo/Collection;)Lcom/synology/dsvideo/model/vo/Collection;

    .line 254
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/VerticalGridView;->getSelectedPosition()I

    move-result p2

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$602(Lcom/synology/dsvideo/ui/CollectionGirdFragment;I)I

    .line 255
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$000(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Z)V

    .line 256
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    .line 257
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 244
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
