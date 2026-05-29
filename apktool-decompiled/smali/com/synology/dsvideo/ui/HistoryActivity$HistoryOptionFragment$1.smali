.class Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment$1;
.super Ljava/lang/Object;
.source "HistoryActivity.java"

# interfaces
.implements Lcom/synology/dsvideo/LoginHelper$LoginListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->login()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment$1;->this$0:Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoginSuccess()V
    .locals 3

    .line 165
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment$1;->this$0:Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 168
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment$1;->this$0:Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;

    invoke-virtual {v1}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 169
    iget-object v1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment$1;->this$0:Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;

    invoke-virtual {v1, v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->startActivity(Landroid/content/Intent;)V

    .line 170
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment$1;->this$0:Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finishAffinity()V

    return-void
.end method
