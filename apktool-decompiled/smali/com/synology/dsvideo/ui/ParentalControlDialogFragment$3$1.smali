.class Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$1;
.super Ljava/lang/Object;
.source "ParentalControlDialogFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

.field final synthetic val$okButton:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;Landroid/widget/Button;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$1;->this$1:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$1;->val$okButton:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 91
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 92
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$1;->val$okButton:Landroid/widget/Button;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 94
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3$1;->val$okButton:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
