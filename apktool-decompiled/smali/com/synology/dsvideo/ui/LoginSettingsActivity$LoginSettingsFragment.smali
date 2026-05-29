.class public Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "LoginSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/LoginSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoginSettingsFragment"
.end annotation


# static fields
.field private static final BACK:I = 0x2

.field private static final OPTION_HTTPS:I = 0x0

.field private static final OPTION_REMEMBER_ME:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/GuidedAction;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 72
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string v0, "login_setting_pref"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/support/v4/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "https_setting"

    .line 73
    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const v1, 0x7f100103

    const v2, 0x7f100101

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v3, "save_ip_account"

    const/4 v4, 0x1

    .line 74
    invoke-interface {p2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 75
    :goto_1
    new-instance v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x0

    .line 76
    invoke-virtual {v1, v2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const-string v2, "HTTPS"

    .line 77
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 78
    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 79
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 75
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x1

    .line 81
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f100168

    .line 82
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 83
    invoke-virtual {v0, p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 84
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 80
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f1000ea

    .line 63
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 66
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f080090

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 67
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 89
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 90
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finishAfterTransition()V

    goto :goto_0

    .line 95
    :cond_1
    new-instance p1, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    .line 92
    :cond_2
    new-instance p1, Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 9

    .line 104
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    .line 105
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "login_setting_pref"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "https_setting"

    .line 106
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const v2, 0x7f100103

    const v3, 0x7f100101

    if-eqz v1, :cond_0

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v3}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string v4, "save_ip_account"

    const/4 v5, 0x1

    .line 107
    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v3}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 108
    :goto_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$LoginSettingsFragment;->getActions()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 110
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/GuidedAction;

    .line 111
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-nez v8, :cond_3

    .line 112
    invoke-virtual {v3, v1}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    .line 114
    :cond_3
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v4

    const-wide/16 v6, 0x1

    cmp-long v8, v4, v6

    if-nez v8, :cond_2

    .line 115
    invoke-virtual {v3, v0}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_4
    return-void
.end method
