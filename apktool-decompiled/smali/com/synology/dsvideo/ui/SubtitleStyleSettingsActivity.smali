.class public Lcom/synology/dsvideo/ui/SubtitleStyleSettingsActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "SubtitleStyleSettingsActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 33
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0023

    .line 34
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsActivity;->setContentView(I)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 38
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const v1, 0x7f0a0157

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentById(I)Landroid/app/Fragment;

    move-result-object v0

    .line 39
    instance-of v1, v0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;

    if-eqz v1, :cond_0

    .line 40
    check-cast v0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;

    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 42
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/FragmentActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 46
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const v1, 0x7f0a0157

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentById(I)Landroid/app/Fragment;

    move-result-object v0

    .line 47
    instance-of v1, v0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;

    if-eqz v1, :cond_0

    .line 48
    check-cast v0, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;

    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsFragment;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 50
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/FragmentActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
