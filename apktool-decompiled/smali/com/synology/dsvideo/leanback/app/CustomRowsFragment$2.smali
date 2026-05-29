.class Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$2;
.super Ljava/lang/Object;
.source "CustomRowsFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/ViewHolderTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setSelectedPosition(IZLandroid/support/v17/leanback/widget/Presenter$ViewHolderTask;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

.field final synthetic val$rowHolderTask:Landroid/support/v17/leanback/widget/Presenter$ViewHolderTask;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Landroid/support/v17/leanback/widget/Presenter$ViewHolderTask;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 646
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$2;->val$rowHolderTask:Landroid/support/v17/leanback/widget/Presenter$ViewHolderTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Landroid/support/v7/widget/RecyclerView$ViewHolder;)V
    .locals 1

    .line 649
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$2;->val$rowHolderTask:Landroid/support/v17/leanback/widget/Presenter$ViewHolderTask;

    check-cast p1, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getRowViewHolder(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/Presenter$ViewHolderTask;->run(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)V

    return-void
.end method
