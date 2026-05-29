.class Lcom/synology/dsvideo/BrowseErrorActivity$1;
.super Ljava/lang/Object;
.source "BrowseErrorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/BrowseErrorActivity;->testError()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/BrowseErrorActivity;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/BrowseErrorActivity;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/synology/dsvideo/BrowseErrorActivity$1;->this$0:Lcom/synology/dsvideo/BrowseErrorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/synology/dsvideo/BrowseErrorActivity$1;->this$0:Lcom/synology/dsvideo/BrowseErrorActivity;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BrowseErrorActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/BrowseErrorActivity$1;->this$0:Lcom/synology/dsvideo/BrowseErrorActivity;

    invoke-static {v1}, Lcom/synology/dsvideo/BrowseErrorActivity;->access$000(Lcom/synology/dsvideo/BrowseErrorActivity;)Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    .line 61
    iget-object v0, p0, Lcom/synology/dsvideo/BrowseErrorActivity$1;->this$0:Lcom/synology/dsvideo/BrowseErrorActivity;

    invoke-static {v0}, Lcom/synology/dsvideo/BrowseErrorActivity;->access$100(Lcom/synology/dsvideo/BrowseErrorActivity;)Lcom/synology/dsvideo/ErrorFragment;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/ErrorFragment;->setErrorContent()V

    return-void
.end method
