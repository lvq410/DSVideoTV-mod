.class Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$2;
.super Ljava/lang/Object;
.source "ParentalControlDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$pinCodeText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$2;->this$0:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$2;->val$pinCodeText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 58
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$2;->val$pinCodeText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 59
    invoke-static {p1}, Lcom/synology/dsvideo/PinCodeManager;->setPinCode(Ljava/lang/String;)V

    .line 60
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$2;->this$0:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->access$000(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;)Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 61
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$2;->this$0:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->access$000(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;)Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;->OnPinCodeEntered()V

    :cond_0
    return-void
.end method
