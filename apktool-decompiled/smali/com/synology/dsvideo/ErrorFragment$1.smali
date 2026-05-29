.class Lcom/synology/dsvideo/ErrorFragment$1;
.super Ljava/lang/Object;
.source "ErrorFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ErrorFragment;->setErrorContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ErrorFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ErrorFragment;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/synology/dsvideo/ErrorFragment$1;->this$0:Lcom/synology/dsvideo/ErrorFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 43
    iget-object p1, p0, Lcom/synology/dsvideo/ErrorFragment$1;->this$0:Lcom/synology/dsvideo/ErrorFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ErrorFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ErrorFragment$1;->this$0:Lcom/synology/dsvideo/ErrorFragment;

    invoke-virtual {p1, v0}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/FragmentTransaction;->commit()I

    return-void
.end method
