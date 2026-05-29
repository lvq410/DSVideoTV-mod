.class public Lcom/synology/dsvideo/ui/SearchActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "SearchActivity.java"


# instance fields
.field private mFragment:Lcom/synology/dsvideo/ui/SearchFragment;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 37
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0021

    .line 38
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchActivity;->setContentView(I)V

    .line 40
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    const v0, 0x7f0a0148

    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/ui/SearchFragment;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchActivity;->mFragment:Lcom/synology/dsvideo/ui/SearchFragment;

    return-void
.end method

# [MOD] 修复：IME 打开时按返回键仅关闭输入法，不退出搜索页
.method public onBackPressed()V
    .locals 3

    # 获取 InputMethodManager
    const-string v0, "input_method"
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/SearchActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    # 检查 IME 是否激活
    if-eqz v0, :cond_super
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z
    move-result v1
    if-eqz v1, :cond_super

    # IME 激活，尝试隐藏
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchActivity;->getCurrentFocus()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :cond_super

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v2
    const/4 v1, 0x0
    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    move-result v0
    # 如果成功隐藏了 IME，就不调用 super（不退出）
    if-nez v0, :cond_return

    :cond_super
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onBackPressed()V

    :cond_return
    return-void
.end method


.method public onSearchRequested()Z
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchActivity;->mFragment:Lcom/synology/dsvideo/ui/SearchFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/SearchFragment;->hasResults()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/synology/dsvideo/ui/SearchActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 47
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 48
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/SearchActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 50
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchActivity;->mFragment:Lcom/synology/dsvideo/ui/SearchFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/SearchFragment;->startRecognition()V

    :goto_0
    const/4 v0, 0x1

    return v0
.end method
