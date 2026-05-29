.class Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;
.super Ljava/lang/Object;
.source "CustomDetailsFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SetSelectionRunnable"
.end annotation


# instance fields
.field mPosition:I

.field mSmooth:Z

.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;->this$0:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 80
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;->mSmooth:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;-><init>(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;->this$0:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;->this$0:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->access$000(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    move-result-object v0

    iget v1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;->mPosition:I

    iget-boolean v2, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;->mSmooth:Z

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setSelectedPosition(IZ)V

    return-void
.end method
