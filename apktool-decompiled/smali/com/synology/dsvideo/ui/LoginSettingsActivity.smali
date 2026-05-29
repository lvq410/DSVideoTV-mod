.class public Lcom/synology/dsvideo/ui/LoginSettingsActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "LoginSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;,
        Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;,
        Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment;
    }
.end annotation


# static fields
.field public static final HTTPS_SETTING:Ljava/lang/String; = "https_setting"

.field public static final PREF_NAME:Ljava/lang/String; = "login_setting_pref"

.field public static final SAVE_IP_ACCOUNT:Ljava/lang/String; = "save_ip_account"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 48
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    .line 50
    new-instance p1, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;-><init>()V

    const v0, 0x1020002

    invoke-static {p0, p1, v0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->addAsRoot(Landroid/support/v4/app/FragmentActivity;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;I)I

    :cond_0
    return-void
.end method
