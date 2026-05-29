.class public Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "LoginSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/LoginSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RememberMeFragment"
.end annotation


# static fields
.field private static final DISABLE:I = 0x1

.field private static final ENABLE:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 177
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 2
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

    .line 194
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    .line 195
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f100103

    .line 196
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 197
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 194
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x1

    .line 199
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f100101

    .line 200
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 201
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 198
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f10011b

    .line 185
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 188
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f080090

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 189
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 4

    .line 206
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 208
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 216
    :goto_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const-string v3, "com.synology.dsvideo"

    invoke-static {v2, v3}, Lcom/synology/sylib/history/ShareHistoryManager;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object v2

    .line 217
    invoke-virtual {v2}, Lcom/synology/sylib/history/ShareHistoryManager;->disableAutoLogin()V

    .line 218
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginSettingsActivity$RememberMeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const-string v3, "login_setting_pref"

    invoke-virtual {v2, v3, v1}, Landroid/support/v4/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 219
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "save_ip_account"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 220
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    return-void
.end method
