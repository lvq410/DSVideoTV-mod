.class public Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "VideoSettingsActivity.java"

# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AutoResumeSettingFragment"
.end annotation

# [MOD] 自动续播设置页（ON/OFF）

# direct methods
.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V
    return-void
.end method

# virtual methods
.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const-string p1, "\u81ea\u52a8\u7eed\u64ad"

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    const v1, 0x7f080092
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0

    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    const-string v2, ""
    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    return-object v1
.end method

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

    # ID 0: ON
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x0
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const v0, 0x7f100103
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const/4 v0, 0x1
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 1: OFF
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x1
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const v0, 0x7f100101
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const/4 v0, 0x1
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 2

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J
    move-result-wide v0
    long-to-int p1, v0

    if-eqz p1, :cond_enable

    # OFF
    const/4 p1, 0x0
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setAutoResume(Z)V
    goto :goto_pop

    :cond_enable
    const/4 p1, 0x1
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setAutoResume(Z)V

    :goto_pop
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;
    move-result-object p1
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V
    return-void
.end method

.method public onResume()V
    .locals 5

    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getAutoResume()Z
    move-result v0
    # v0 = true → selected = 0 (ON), false → selected = 1 (OFF)
    if-nez v0, :cond_on
    const/4 v0, 0x1
    goto :goto_set
    :cond_on
    const/4 v0, 0x0

    :goto_set
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;->getActions()Ljava/util/List;
    move-result-object v1
    const/4 v2, 0x0
    const/4 v3, 0x1

    :goto_loop
    invoke-interface {v1}, Ljava/util/List;->size()I
    move-result v4
    if-ge v2, v4, :cond_done

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/support/v17/leanback/widget/GuidedAction;

    if-ne v2, v0, :cond_next
    invoke-virtual {v4, v3}, Landroid/support/v17/leanback/widget/GuidedAction;->setChecked(Z)V
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;->setSelectedActionPosition(I)V

    :cond_next
    add-int/lit8 v2, v2, 0x1
    goto :goto_loop

    :cond_done
    return-void
.end method
