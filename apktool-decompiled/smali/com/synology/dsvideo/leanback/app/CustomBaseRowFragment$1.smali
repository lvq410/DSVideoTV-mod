.class Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment$1;
.super Landroid/support/v17/leanback/widget/OnChildViewHolderSelectedListener;
.source "CustomBaseRowFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;

    invoke-direct {p0}, Landroid/support/v17/leanback/widget/OnChildViewHolderSelectedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildViewHolderSelected(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$ViewHolder;II)V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;

    invoke-static {v0, p3}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->access$002(Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;I)I

    .line 50
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onRowSelected(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$ViewHolder;II)V

    return-void
.end method
