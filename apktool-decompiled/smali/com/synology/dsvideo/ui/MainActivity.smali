.class public Lcom/synology/dsvideo/ui/MainActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "MainActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 2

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

    .line 51
    :cond_1
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onBackPressed()V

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
