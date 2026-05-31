.class public Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "VideoSettingsActivity.java"

# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HomePageSortSettingFragment"
.end annotation

# [MOD] 主页排序设置：最近添加 / 最近观看

# direct methods
.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V
    return-void
.end method

# virtual methods
.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const-string p1, "\u4e3b\u9875\u6392\u5e8f"

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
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

    const/4 v2, 0x1

    # ID 0: 最近添加
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x0
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "\u6700\u8fd1\u6dfb\u52a0"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object p2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # ID 1: 最近观看
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0x1
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v0, "\u6700\u8fd1\u89c2\u770b"
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object p2
    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p2, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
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
    # 重置 v0 类型（从 long 变回 object）
    const/4 v0, 0x0

    if-eqz p1, :cond_added

    # 最近观看
    const-string p1, "recently_watched"
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setHomePageSort(Ljava/lang/String;)V
    goto :goto_pop

    :cond_added
    const-string p1, "recently_added"
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setHomePageSort(Ljava/lang/String;)V

    :goto_pop
    # [MOD] 设置变更标志，主页 onResume 时刷新
    const/4 v0, 0x1
    sput-boolean v0, Lcom/synology/dsvideo/Common;->sHomePageSortChanged:Z

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;
    move-result-object p1
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V
    return-void
.end method

.method public onResume()V
    .locals 5

    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getHomePageSort()Ljava/lang/String;
    move-result-object v0

    # 默认选中 0 (最近添加)
    const/4 v1, 0x0
    const-string v2, "recently_watched"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :goto_set
    const/4 v1, 0x1

    :goto_set
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;->getActions()Ljava/util/List;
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

    if-ne v2, v1, :cond_next
    invoke-virtual {v4, v3}, Landroid/support/v17/leanback/widget/GuidedAction;->setChecked(Z)V
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;->setSelectedActionPosition(I)V

    :cond_next
    add-int/lit8 v2, v2, 0x1
    goto :goto_loop

    :cond_done
    return-void
.end method
