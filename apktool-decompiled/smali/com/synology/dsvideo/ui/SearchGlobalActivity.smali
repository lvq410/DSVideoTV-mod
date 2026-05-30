.class public Lcom/synology/dsvideo/ui/SearchGlobalActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "SearchGlobalActivity.java"


# instance fields
.field private mFragment:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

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

    const p1, 0x7f0c0022

    .line 38
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalActivity;->setContentView(I)V

    .line 40
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    const v0, 0x7f0a0148

    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalActivity;->mFragment:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    return-void
.end method

# [MOD] 双击返回键退出搜索页（2秒内连按两次）
.method public onBackPressed()V
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0

    iget-wide v2, p0, Lcom/synology/dsvideo/ui/SearchGlobalActivity;->mLastBackPressTime:J

    sub-long v4, v0, v2
    const-wide/16 v2, 0x7d0

    cmp-long v4, v4, v2
    if-gez v4, :cond_first_press

    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onBackPressed()V
    goto :goto_return

    :cond_first_press
    iput-wide v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalActivity;->mLastBackPressTime:J

    :goto_return
    return-void
.end method


.method public onSearchRequested()Z
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalActivity;->mFragment:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->hasResults()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/synology/dsvideo/ui/SearchGlobalActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 47
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/SearchGlobalActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalActivity;->mFragment:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->startRecognition()V

    :goto_0
    const/4 v0, 0x1

    return v0
.end method
