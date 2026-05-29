.class Lcom/synology/dsvideo/ui/MainFragment$5;
.super Ljava/lang/Object;
.source "MainFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/MainFragment;->setupEventListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/MainFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/MainFragment;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment$5;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 292
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$5;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/MainFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/SearchGlobalActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 293
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$5;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/ui/MainFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
