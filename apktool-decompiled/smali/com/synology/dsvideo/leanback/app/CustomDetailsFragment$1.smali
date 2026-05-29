.class Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;
.super Ljava/lang/Object;
.source "CustomDetailsFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->access$200(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->access$200(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 101
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
