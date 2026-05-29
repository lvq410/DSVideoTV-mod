.class final Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;
.super Ljava/lang/Object;
.source "CollectionGirdFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/CollectionGirdFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewSelectedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Lcom/synology/dsvideo/ui/CollectionGirdFragment$1;)V
    .locals 0

    .line 275
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 0

    .line 279
    instance-of p1, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p1, :cond_0

    .line 280
    move-object p1, p2

    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    .line 281
    iget-object p3, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-static {p3}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$700(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)Lcom/synology/dsvideo/BackgroundHelper;

    move-result-object p3

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object p1

    const/4 p4, 0x0

    invoke-virtual {p3, p1, p4}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    goto :goto_0

    .line 283
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$700(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)Lcom/synology/dsvideo/BackgroundHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/BackgroundHelper;->setBackgroundToDefault()V

    .line 285
    :goto_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$800(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->indexOf(Ljava/lang/Object;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->isLastRow(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 286
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->access$900(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 275
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
