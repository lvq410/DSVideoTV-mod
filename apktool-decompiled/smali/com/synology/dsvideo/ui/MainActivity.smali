.class public Lcom/synology/dsvideo/ui/MainActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "MainActivity.java"

# [MOD] 双击返回退出主页
# instance fields
.field private mLastBackPressTime:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 6

    .line 38
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const v1, 0x7f0a00f3

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/ui/MainFragment;

    if-eqz v0, :cond_1

    .line 40
    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/MainFragment;->getMainFragment()Landroid/support/v4/app/Fragment;

    move-result-object v0

    .line 41
    instance-of v1, v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    if-eqz v1, :cond_0

    .line 42
    check-cast v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->onCollectionPop()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 45
    :cond_0
    instance-of v1, v0, Lcom/synology/dsvideo/ui/TabContainerFragment;

    if-eqz v1, :cond_1

    .line 46
    check-cast v0, Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/TabContainerFragment;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    # [MOD] 侧边栏收起时按返回先展开
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;
    move-result-object v0
    const v1, 0x7f0a00f3
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;
    move-result-object v0
    instance-of v1, v0, Landroid/support/v17/leanback/app/BrowseSupportFragment;
    if-eqz v1, :cond_mod_sidebar_done
    check-cast v0, Landroid/support/v17/leanback/app/BrowseSupportFragment;
    invoke-virtual {v0}, Landroid/support/v17/leanback/app/BrowseSupportFragment;->isShowingHeaders()Z
    move-result v1
    if-nez v1, :cond_mod_sidebar_done
    # 侧边栏收起，展开它
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/app/BrowseSupportFragment;->startHeadersTransition(Z)V
    return-void
    :cond_mod_sidebar_done

    # [MOD] 双击返回才退出，第一次按显示 Toast
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0

    iget-wide v2, p0, Lcom/synology/dsvideo/ui/MainActivity;->mLastBackPressTime:J

    sub-long v4, v0, v2
    const-wide/16 v2, 0x7d0

    cmp-long v4, v4, v2
    if-gez v4, :cond_first_back

    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onBackPressed()V
    goto :goto_back_done

    :cond_first_back
    iput-wide v0, p0, Lcom/synology/dsvideo/ui/MainActivity;->mLastBackPressTime:J
    const-string v0, "\u518d\u6309\u4e00\u6b21\u9000\u51fa"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_back_done
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 33
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001f

    .line 34
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/MainActivity;->setContentView(I)V

    return-void
.end method
