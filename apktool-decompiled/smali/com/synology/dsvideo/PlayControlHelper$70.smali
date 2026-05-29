.class Lcom/synology/dsvideo/PlayControlHelper$70;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->openThirdPartyPlayer(Landroid/support/v4/app/Fragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1630
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$70;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$70;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1632
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$70;->val$alertDialog:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->requestFocus()Z

    return-void
.end method
