.class final Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;
.super Ljava/lang/Object;
.source "VideoGridFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewSelectedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/VideoGridFragment;)V
    .locals 0

    .line 331
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/VideoGridFragment;Lcom/synology/dsvideo/ui/VideoGridFragment$1;)V
    .locals 0

    .line 331
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/VideoGridFragment;)V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 0

    .line 335
    instance-of p1, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p1, :cond_0

    .line 336
    move-object p1, p2

    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    .line 337
    iget-object p3, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-static {p3}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$800(Lcom/synology/dsvideo/ui/VideoGridFragment;)Lcom/synology/dsvideo/BackgroundHelper;

    move-result-object p3

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object p1

    const/4 p4, 0x0

    invoke-virtual {p3, p1, p4}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    .line 339
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$900(Lcom/synology/dsvideo/ui/VideoGridFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->indexOf(Ljava/lang/Object;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/ui/VideoGridFragment;->isLastRow(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 340
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$1000(Lcom/synology/dsvideo/ui/VideoGridFragment;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 331
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
