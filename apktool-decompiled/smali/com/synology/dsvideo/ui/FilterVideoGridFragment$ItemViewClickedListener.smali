.class final Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewClickedListener;
.super Ljava/lang/Object;
.source "FilterVideoGridFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/FilterVideoGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewClickedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/FilterVideoGridFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/FilterVideoGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;Lcom/synology/dsvideo/ui/FilterVideoGridFragment$1;)V
    .locals 0

    .line 169
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;)V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 1

    .line 173
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    .line 174
    instance-of p3, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p3, :cond_0

    .line 175
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 176
    iget-object p3, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/FilterVideoGridFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p1, p4, v0, p2}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->access$300(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 169
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
