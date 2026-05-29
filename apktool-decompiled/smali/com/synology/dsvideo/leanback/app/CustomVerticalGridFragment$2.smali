.class Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;
.super Ljava/lang/Object;
.source "CustomVerticalGridFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 3

    .line 113
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->getSelectedPosition()I

    move-result v0

    .line 114
    invoke-static {}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->access$100()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "grid selected position "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VerticalGridFragment"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    :cond_0
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-static {v1, v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->access$200(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;I)V

    .line 116
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->access$300(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 117
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->access$300(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 109
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;->onItemSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
