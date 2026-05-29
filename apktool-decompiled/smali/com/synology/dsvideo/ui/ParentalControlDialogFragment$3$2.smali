.class Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$2;
.super Ljava/lang/Object;
.source "ParentalControlDialogFragment.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$2;->this$1:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 101
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$2;->this$1:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->val$pinCodeText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 102
    invoke-static {p1}, Lcom/synology/dsvideo/PinCodeManager;->setPinCode(Ljava/lang/String;)V

    .line 103
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$2;->this$1:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->this$0:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->access$000(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;)Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 104
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$2;->this$1:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->this$0:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->access$000(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;)Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;->OnPinCodeEntered()V

    .line 106
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$2;->this$1:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x0

    return p1
.end method
