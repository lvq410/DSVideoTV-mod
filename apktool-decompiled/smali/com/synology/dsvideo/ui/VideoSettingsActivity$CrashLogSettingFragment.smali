.class public Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "VideoSettingsActivity.java"

# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CrashLogSettingFragment"
.end annotation

# [MOD] 崩溃日志设置页：ON/OFF 开关 + 崩溃模拟

# direct methods
.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V
    return-void
.end method

# virtual methods
.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const-string p1, "\u5d29\u6e83\u65e5\u5fd7"

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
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
    .locals 3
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
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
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
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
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

    # ID 2: 崩溃模拟
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x2
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "\u5d29\u6e83\u6a21\u62df"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 3: 清理日志
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x3
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "\u6e05\u7406\u65e5\u5fd7"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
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

    const/4 v0, 0x1
    if-eq p1, v0, :cond_disable

    const/4 v0, 0x2
    if-eq p1, v0, :cond_crash

    const/4 v0, 0x3
    if-eq p1, v0, :cond_clear

    goto :goto_pop

    # ON
    :cond_enable
    const/4 p1, 0x1
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setCrashLogEnabled(Z)V
    goto :goto_pop

    # OFF
    :cond_disable
    const/4 p1, 0x0
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setCrashLogEnabled(Z)V
    goto :goto_pop

    # 崩溃模拟
    :cond_crash
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "CrashLogger test: deliberate crash from settings"
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1

    # 清理日志
    :cond_clear
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object p1
    const/4 v0, 0x0
    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    if-eqz p1, :goto_pop
    new-instance v0, Ljava/io/File;
    const-string v1, "crash_log.txt"
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    # 刷新页面显示新大小
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->onResume()V
    # 通知 adapter 刷新第 3 项（清理日志）
    const/4 p1, 0x3
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->notifyActionChanged(I)V
    goto :goto_pop2

    :goto_pop
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;
    move-result-object p1
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V
    :goto_pop2
    return-void
.end method

.method public onResume()V
    .locals 5

    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isCrashLogEnabled()Z
    move-result v0
    # v0 = true → selected = 0 (ON), false → selected = 1 (OFF)
    if-nez v0, :cond_on
    const/4 v0, 0x1
    goto :goto_set
    :cond_on
    const/4 v0, 0x0

    :goto_set
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActions()Ljava/util/List;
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
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->setSelectedActionPosition(I)V

    :cond_next
    add-int/lit8 v2, v2, 0x1
    goto :goto_loop

    :cond_done
    # 更新"清理日志"按钮的 description 为文件大小
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActions()Ljava/util/List;
    move-result-object v0
    const/4 v1, 0x3
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v2
    if-le v2, v1, :cond_no_size

    # 获取 id=3 的 action（index 3）
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction;

    # 获取文件大小
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v1
    if-eqz v1, :cond_no_file
    new-instance v2, Ljava/io/File;
    const-string v3, "crash_log.txt"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :cond_no_file

    invoke-virtual {v2}, Ljava/io/File;->length()J
    move-result-wide v1
    # 格式化为 KB
    const-wide/16 v3, 0x400
    div-long/2addr v1, v3
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v1, " KB"
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V
    goto :cond_no_size

    :cond_no_file
    const-string v1, "\u65e0\u65e5\u5fd7"
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    :cond_no_size
    return-void
.end method
