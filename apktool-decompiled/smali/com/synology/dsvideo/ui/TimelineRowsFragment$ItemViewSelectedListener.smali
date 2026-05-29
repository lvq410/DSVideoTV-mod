.class final Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;
.super Ljava/lang/Object;
.source "TimelineRowsFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/TimelineRowsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewSelectedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 313
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;)V
    .locals 0

    .line 313
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 0

    .line 317
    instance-of p1, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p1, :cond_0

    .line 318
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 319
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$802(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 320
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$900(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Lcom/synology/dsvideo/BackgroundHelper;

    move-result-object p1

    iget-object p2, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {p2}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$800(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 313
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
