.class public Lcom/synology/dsvideo/ui/WelcomeFragment;
.super Landroid/support/v4/app/Fragment;
.source "WelcomeFragment.java"


# instance fields
.field private mUnbinder:Lbutterknife/Unbinder;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 2

    .line 38
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 39
    new-instance p1, Lcom/synology/dsvideo/LoginHelper;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/WelcomeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/synology/dsvideo/LoginHelper;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/WelcomeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "logout"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 41
    invoke-virtual {p1}, Lcom/synology/dsvideo/LoginHelper;->disableAutoLogin()V

    goto :goto_0

    .line 43
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/ui/WelcomeFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/WelcomeFragment$1;-><init>(Lcom/synology/dsvideo/ui/WelcomeFragment;)V

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/LoginHelper;->setLoginListener(Lcom/synology/dsvideo/LoginHelper$LoginListener;)V

    .line 53
    invoke-virtual {p1}, Lcom/synology/dsvideo/LoginHelper;->autoLoginIfNeed()V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 26
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 27
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/CacheManager;->clear()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0036

    const/4 v0, 0x0

    .line 32
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 33
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    move-result-object p2

    iput-object p2, p0, Lcom/synology/dsvideo/ui/WelcomeFragment;->mUnbinder:Lbutterknife/Unbinder;

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 58
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    .line 59
    iget-object v0, p0, Lcom/synology/dsvideo/ui/WelcomeFragment;->mUnbinder:Lbutterknife/Unbinder;

    invoke-interface {v0}, Lbutterknife/Unbinder;->unbind()V

    return-void
.end method

.method onHistoryClick()V
    .locals 3

    .line 68
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/WelcomeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/HistoryActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 69
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/WelcomeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Landroid/support/v4/util/Pair;

    invoke-static {v1, v2}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;[Landroid/support/v4/util/Pair;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    .line 70
    invoke-virtual {p0, v0, v1}, Lcom/synology/dsvideo/ui/WelcomeFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method onLoginClick()V
    .locals 3

    .line 63
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/WelcomeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 64
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/WelcomeFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
