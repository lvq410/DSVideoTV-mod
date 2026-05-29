.class Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;
.super Ljava/lang/Object;
.source "ParentalControlDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;

.field final synthetic val$pinCodeText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;Landroid/app/AlertDialog;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->this$0:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->val$alertDialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->val$pinCodeText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 2

    .line 76
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->val$alertDialog:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    const/4 v0, 0x0

    .line 77
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 78
    iget-object v0, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->val$pinCodeText:Landroid/widget/EditText;

    new-instance v1, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$1;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$1;-><init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 98
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->val$pinCodeText:Landroid/widget/EditText;

    new-instance v0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$2;-><init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void
.end method
