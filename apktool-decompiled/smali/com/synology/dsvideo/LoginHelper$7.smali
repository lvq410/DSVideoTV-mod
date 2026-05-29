.class Lcom/synology/dsvideo/LoginHelper$7;
.super Ljava/lang/Object;
.source "LoginHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LoginHelper;->handleLoginError(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/LoginHelper;

.field final synthetic val$otpView:Landroid/widget/EditText;

.field final synthetic val$trustCheck:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/LoginHelper;Landroid/widget/EditText;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper$7;->this$0:Lcom/synology/dsvideo/LoginHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/LoginHelper$7;->val$otpView:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/synology/dsvideo/LoginHelper$7;->val$trustCheck:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 218
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$7;->this$0:Lcom/synology/dsvideo/LoginHelper;

    iget-object p2, p0, Lcom/synology/dsvideo/LoginHelper$7;->val$otpView:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/synology/dsvideo/LoginHelper;->access$202(Lcom/synology/dsvideo/LoginHelper;Ljava/lang/String;)Ljava/lang/String;

    .line 220
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportTrustDevice()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 221
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$7;->this$0:Lcom/synology/dsvideo/LoginHelper;

    iget-object p2, p0, Lcom/synology/dsvideo/LoginHelper$7;->val$trustCheck:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/synology/dsvideo/LoginHelper;->access$302(Lcom/synology/dsvideo/LoginHelper;Z)Z

    .line 225
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$7;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/LoginHelper;->access$1000(Lcom/synology/dsvideo/LoginHelper;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/synology/dsvideo/LoginHelper$7$1;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/LoginHelper$7$1;-><init>(Lcom/synology/dsvideo/LoginHelper$7;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
