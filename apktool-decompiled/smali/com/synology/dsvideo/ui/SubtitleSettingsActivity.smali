.class public Lcom/synology/dsvideo/ui/SubtitleSettingsActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "SubtitleSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;,
        Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$AutoDownloadSubSettingFragment;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 40
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    .line 42
    new-instance p1, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;-><init>()V

    const v0, 0x1020002

    invoke-static {p0, p1, v0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->addAsRoot(Landroid/support/v4/app/FragmentActivity;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;I)I

    :cond_0
    return-void
.end method
