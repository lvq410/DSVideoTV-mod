.class final Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;
.super Ljava/lang/Object;
.source "SearchFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/SearchFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewSelectedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/SearchFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/SearchFragment;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/SearchFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/SearchFragment;Lcom/synology/dsvideo/ui/SearchFragment$1;)V
    .locals 0

    .line 259
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/SearchFragment;)V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 0

    .line 263
    instance-of p1, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p1, :cond_0

    .line 264
    move-object p1, p2

    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    .line 265
    iget-object p3, p0, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/SearchFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->access$402(Lcom/synology/dsvideo/ui/SearchFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 266
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/SearchFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/SearchFragment;->access$500(Lcom/synology/dsvideo/ui/SearchFragment;)Lcom/synology/dsvideo/BackgroundHelper;

    move-result-object p1

    iget-object p3, p0, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/SearchFragment;

    invoke-static {p3}, Lcom/synology/dsvideo/ui/SearchFragment;->access$400(Lcom/synology/dsvideo/ui/SearchFragment;)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p1, p3, p4}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    .line 270
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/SearchFragment;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/SearchFragment;->mvideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iget-object p2, p0, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/SearchFragment;

    iget-object p2, p2, Lcom/synology/dsvideo/ui/SearchFragment;->mvideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-ne p1, p2, :cond_1

    .line 271
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/SearchFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/SearchFragment;->access$600(Lcom/synology/dsvideo/ui/SearchFragment;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 259
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
