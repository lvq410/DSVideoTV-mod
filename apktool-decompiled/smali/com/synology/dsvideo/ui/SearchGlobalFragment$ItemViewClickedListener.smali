.class final Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewClickedListener;
.super Ljava/lang/Object;
.source "SearchGlobalFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/SearchGlobalFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewClickedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V
    .locals 0

    .line 385
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Lcom/synology/dsvideo/ui/SearchGlobalFragment$1;)V
    .locals 0

    .line 385
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 0

    .line 389
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    .line 390
    instance-of p3, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p3, :cond_0

    .line 391
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 392
    iget-object p3, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-static {p3, p1, p2}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->access$600(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 385
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
