.class Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment$1;
.super Ljava/lang/Object;
.source "HistoryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;

.field final synthetic val$fm:Landroid/support/v4/app/FragmentManager;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;Landroid/support/v4/app/FragmentManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 234
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment$1;->this$0:Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment$1;->val$fm:Landroid/support/v4/app/FragmentManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment$1;->val$fm:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    .line 237
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment$1;->val$fm:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    return-void
.end method
