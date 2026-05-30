.class public Lcom/synology/dsvideo/ui/SearchActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "SearchActivity.java"


# instance fields
.field private mFragment:Lcom/synology/dsvideo/ui/SearchFragment;

# [MOD] 双击返回退出搜索页
.field private mLastBackPressTime:J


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

# [MOD] 双击返回键退出搜索页（2秒内连按两次）
.method public onBackPressed()V
    .locals 6

    # 获取当前时间
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0

    # 读取上次按返回键时间
    iget-wide v2, p0, Lcom/synology/dsvideo/ui/SearchActivity;->mLastBackPressTime:J

    # 计算间隔
    sub-long v4, v0, v2
    const-wide/16 v2, 0x7d0

    # 间隔 < 2000ms → 真正退出
    cmp-long v4, v4, v2
    if-gez v4, :cond_first_press

    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onBackPressed()V
    goto :goto_return

    :cond_first_press
    # 第一次按：记录时间，不退出
    iput-wide v0, p0, Lcom/synology/dsvideo/ui/SearchActivity;->mLastBackPressTime:J

    :goto_return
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
