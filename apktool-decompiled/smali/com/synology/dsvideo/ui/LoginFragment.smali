.class public Lcom/synology/dsvideo/ui/LoginFragment;
.super Lcom/synology/dsvideo/ui/BasicFragment;
.source "LoginFragment.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field mAccountEditText:Landroid/widget/EditText;

.field mAddressEditText:Landroid/widget/EditText;

.field mLoginButton:Lcom/synology/dsvideo/ui/widget/CustomButton;

.field mPasswordEditText:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/BasicFragment;-><init>()V

    return-void
.end method

.method private hideSoftKeyboard(Landroid/view/View;)V
    .locals 2

    .line 65
    :try_start_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 66
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private login()V
    .locals 5

    .line 96
    iget-object v0, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAddressEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 97
    iget-object v1, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAccountEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 98
    iget-object v2, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mPasswordEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 100
    new-instance v3, Lcom/synology/dsvideo/LoginHelper;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/synology/dsvideo/LoginHelper;-><init>(Landroid/content/Context;)V

    .line 101
    new-instance v4, Lcom/synology/dsvideo/ui/LoginFragment$1;

    invoke-direct {v4, p0}, Lcom/synology/dsvideo/ui/LoginFragment$1;-><init>(Lcom/synology/dsvideo/ui/LoginFragment;)V

    invoke-virtual {v3, v4}, Lcom/synology/dsvideo/LoginHelper;->setLoginListener(Lcom/synology/dsvideo/LoginHelper$LoginListener;)V

    const/4 v4, 0x0

    .line 108
    invoke-virtual {v3, v0, v1, v2, v4}, Lcom/synology/dsvideo/LoginHelper;->login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 73
    invoke-super {p0, p1}, Lcom/synology/dsvideo/ui/BasicFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 74
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAddressEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 75
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAddressEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_0

    .line 76
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAccountEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 77
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAccountEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_0

    .line 78
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mPasswordEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 79
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mPasswordEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_0

    .line 81
    :cond_2
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mLoginButton:Lcom/synology/dsvideo/ui/widget/CustomButton;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/CustomButton;->requestFocus()Z

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 34
    invoke-super {p0, p1}, Lcom/synology/dsvideo/ui/BasicFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0030

    const/4 v0, 0x0

    .line 39
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    .line 42
    iget-object p2, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAddressEditText:Landroid/widget/EditText;

    invoke-virtual {p2, p0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 43
    iget-object p2, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAccountEditText:Landroid/widget/EditText;

    invoke-virtual {p2, p0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 44
    iget-object p2, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mPasswordEditText:Landroid/widget/EditText;

    invoke-virtual {p2, p0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-object p1
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 51
    iget-object p3, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mPasswordEditText:Landroid/widget/EditText;

    const/4 v0, 0x1

    if-ne p1, p3, :cond_1

    const/4 p3, 0x5

    if-eq p2, p3, :cond_0

    const/4 p3, 0x6

    if-ne p2, p3, :cond_1

    .line 52
    :cond_0
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/LoginFragment;->hideSoftKeyboard(Landroid/view/View;)V

    .line 53
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/LoginFragment;->login()V

    return v0

    .line 55
    :cond_1
    iget-object p3, p0, Lcom/synology/dsvideo/ui/LoginFragment;->mAddressEditText:Landroid/widget/EditText;

    if-ne p1, p3, :cond_2

    const/4 p3, 0x7

    if-ne p2, p3, :cond_2

    .line 56
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/LoginFragment;->hideSoftKeyboard(Landroid/view/View;)V

    return v0

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method onLoginClick()V
    .locals 0

    .line 86
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/LoginFragment;->login()V

    return-void
.end method

.method onSettingClick()V
    .locals 3

    .line 90
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/LoginSettingsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 91
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Landroid/support/v4/util/Pair;

    invoke-static {v1, v2}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;[Landroid/support/v4/util/Pair;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    .line 92
    invoke-virtual {p0, v0, v1}, Lcom/synology/dsvideo/ui/LoginFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method
