.class public Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "SubtitleSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/SubtitleSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubtitleSettingFragment"
.end annotation


# static fields
.field private static final AUTO_DOWNLOAD_SUB:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method private updateValue()V
    .locals 4

    .line 83
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;->getActions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction;

    .line 84
    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v2

    long-to-int v3, v2

    if-eqz v3, :cond_0

    goto :goto_0

    .line 86
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isAutoDownloadSubtitle()Z

    move-result v2

    if-eqz v2, :cond_1

    const v2, 0x7f10016c

    goto :goto_1

    :cond_1
    const v2, 0x7f10015a

    :goto_1
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 87
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_2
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

    .line 60
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    .line 61
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f100026

    .line 62
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 63
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 60
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f10012d

    .line 53
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f080091

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 55
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 68
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 69
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    new-instance p1, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$AutoDownloadSubSettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$AutoDownloadSubSettingFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 78
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    .line 79
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SubtitleSettingsActivity$SubtitleSettingFragment;->updateValue()V

    return-void
.end method
