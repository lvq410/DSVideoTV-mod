.class public Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "VideoSettingsActivity.java"

# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExternalPlayerSettingFragment"
.end annotation


# [MOD] 外部播放器选择设置页
# ID 0=auto, 1=mx_pro, 2=mx_free, 3=vlc, 4=nplayer, 5=mpv, 6=system_default

# direct methods
.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V
    return-void
.end method


# virtual methods
.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const-string p1, "\u5916\u90e8\u64ad\u653e\u5668"

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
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
    .locals 4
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

    const/4 v3, 0x1

    # ID 0: Auto
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x0
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "\u81ea\u52a8"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 1: MX Player Pro
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x1
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "MX Player Pro"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 2: MX Player Free
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x2
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "MX Player Free"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 3: VLC
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x3
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "VLC"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 4: nPlayer
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x4
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "nPlayer"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 5: mpv
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x5
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "mpv"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 6: System Default
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x6
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "\u7cfb\u7edf\u9ed8\u8ba4"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 2

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;
    move-result-object v0

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J
    move-result-wide v0
    long-to-int p1, v0

    # 映射 ID 到偏好值
    packed-switch p1, :pswitch_data_0

    # 默认 auto
    const-string p1, "auto"
    goto :goto_save

    :pswitch_0
    const-string p1, "auto"
    goto :goto_save

    :pswitch_1
    const-string p1, "mx_pro"
    goto :goto_save

    :pswitch_2
    const-string p1, "mx_free"
    goto :goto_save

    :pswitch_3
    const-string p1, "vlc"
    goto :goto_save

    :pswitch_4
    const-string p1, "nplayer"
    goto :goto_save

    :pswitch_5
    const-string p1, "mpv"
    goto :goto_save

    :pswitch_6
    const-string p1, "system_default"

    :goto_save
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setExternalPlayer(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;
    move-result-object p1
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method

.method public onResume()V
    .locals 7

    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    # 获取当前偏好值，映射到 action ID
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getExternalPlayer()Ljava/lang/String;
    move-result-object v0

    # 默认选中 ID 0 (auto)
    const/4 v1, 0x0

    const-string v2, "mx_pro"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_r1
    const/4 v1, 0x1
    goto :goto_set

    :cond_r1
    const-string v2, "mx_free"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_r2
    const/4 v1, 0x2
    goto :goto_set

    :cond_r2
    const-string v2, "vlc"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_r3
    const/4 v1, 0x3
    goto :goto_set

    :cond_r3
    const-string v2, "nplayer"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_r4
    const/4 v1, 0x4
    goto :goto_set

    :cond_r4
    const-string v2, "mpv"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_r5
    const/4 v1, 0x5
    goto :goto_set

    :cond_r5
    const-string v2, "system_default"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :goto_set
    const/4 v1, 0x6

    :goto_set
    # 遍历 actions 设置选中状态
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->getActions()Ljava/util/List;
    move-result-object v0
    const/4 v2, 0x0
    const/4 v3, 0x1

    :goto_loop
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v4
    if-ge v2, v4, :cond_done

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/support/v17/leanback/widget/GuidedAction;

    invoke-virtual {v4}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J
    move-result-wide v5
    int-to-long v5, v1

    invoke-virtual {v4}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J
    move-result-wide v5

    int-to-long v5, v1
    # 重新获取 action ID 来比较
    invoke-virtual {v4}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J
    move-result-wide v5

    # 比较 v2 (当前索引) 与 v1 (目标索引) — 因为 action ID == 索引
    if-ne v2, v1, :cond_next

    invoke-virtual {v4, v3}, Landroid/support/v17/leanback/widget/GuidedAction;->setChecked(Z)V
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;->setSelectedActionPosition(I)V

    :cond_next
    add-int/lit8 v2, v2, 0x1
    goto :goto_loop

    :cond_done
    return-void
.end method
