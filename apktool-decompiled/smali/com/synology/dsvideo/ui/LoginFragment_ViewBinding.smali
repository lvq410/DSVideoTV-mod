.class public Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;
.super Ljava/lang/Object;
.source "LoginFragment_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/synology/dsvideo/ui/LoginFragment;

.field private view2131362031:Landroid/view/View;

.field private view2131362134:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/ui/LoginFragment;Landroid/view/View;)V
    .locals 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/LoginFragment;

    const-string v0, "field \'mAddressEditText\'"

    .line 28
    const-class v1, Landroid/widget/EditText;

    const v2, 0x7f0a0026

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/LoginFragment;->mAddressEditText:Landroid/widget/EditText;

    const-string v0, "field \'mAccountEditText\'"

    .line 29
    const-class v1, Landroid/widget/EditText;

    const v2, 0x7f0a000b

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/LoginFragment;->mAccountEditText:Landroid/widget/EditText;

    const-string v0, "field \'mPasswordEditText\'"

    .line 30
    const-class v1, Landroid/widget/EditText;

    const v2, 0x7f0a011b

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/LoginFragment;->mPasswordEditText:Landroid/widget/EditText;

    const-string v0, "field \'mLoginButton\' and method \'onLoginClick\'"

    const v1, 0x7f0a00ef

    .line 31
    invoke-static {p2, v1, v0}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v2, "field \'mLoginButton\'"

    .line 32
    const-class v3, Lcom/synology/dsvideo/ui/widget/CustomButton;

    invoke-static {v0, v1, v2, v3}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/ui/widget/CustomButton;

    iput-object v1, p1, Lcom/synology/dsvideo/ui/LoginFragment;->mLoginButton:Lcom/synology/dsvideo/ui/widget/CustomButton;

    .line 33
    iput-object v0, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->view2131362031:Landroid/view/View;

    .line 34
    new-instance v1, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding$1;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding$1;-><init>(Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;Lcom/synology/dsvideo/ui/LoginFragment;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0a0156

    const-string v1, "method \'onSettingClick\'"

    .line 40
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 41
    iput-object p2, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->view2131362134:Landroid/view/View;

    .line 42
    new-instance v0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding$2;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding$2;-><init>(Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;Lcom/synology/dsvideo/ui/LoginFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/LoginFragment;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 55
    iput-object v1, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->target:Lcom/synology/dsvideo/ui/LoginFragment;

    .line 57
    iput-object v1, v0, Lcom/synology/dsvideo/ui/LoginFragment;->mAddressEditText:Landroid/widget/EditText;

    .line 58
    iput-object v1, v0, Lcom/synology/dsvideo/ui/LoginFragment;->mAccountEditText:Landroid/widget/EditText;

    .line 59
    iput-object v1, v0, Lcom/synology/dsvideo/ui/LoginFragment;->mPasswordEditText:Landroid/widget/EditText;

    .line 60
    iput-object v1, v0, Lcom/synology/dsvideo/ui/LoginFragment;->mLoginButton:Lcom/synology/dsvideo/ui/widget/CustomButton;

    .line 62
    iget-object v0, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->view2131362031:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    iput-object v1, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->view2131362031:Landroid/view/View;

    .line 64
    iget-object v0, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->view2131362134:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    iput-object v1, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;->view2131362134:Landroid/view/View;

    return-void

    .line 54
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
