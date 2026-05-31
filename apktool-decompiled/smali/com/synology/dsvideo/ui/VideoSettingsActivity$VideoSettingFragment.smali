.class public Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "VideoSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoSettingFragment"
.end annotation


# static fields
.field private static final AC3_PASSTHROUTH:I = 0x2

.field private static final AC3_PASSTHROUTH_THIRD_PARTY:I = 0x6

.field private static final DISPLAY_UNWATCH_MARK:I = 0x4

.field private static final DTS_PASSTHROUTH:I = 0x3

.field private static final ENABLE_TRANSCODE:I = 0x0

.field private static final FORCE_OPEN_THIRD_PARTY_PLAYER:I = 0x5

.field private static final PLAY_QUALITY:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method private addActions(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/GuidedAction;",
            ">;)V"
        }
    .end annotation

    .line 109
    # [MOD] 主页排序放在设置最上面 (id=10)
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v1, 0xa
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object v0
    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v1, "\u4e3b\u9875\u6392\u5e8f"
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object v0
    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object v0
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->supportTranscode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x0

    .line 111
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f100195

    .line 112
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 113
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 110
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x1

    .line 115
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f10012f

    .line 116
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 117
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 114
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/Utils;->isSwissComm()Z

    move-result v0

    if-nez v0, :cond_1

    .line 120
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x5

    .line 121
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    # [MOD] 标题改为 "External Player"
    const-string v1, "\u5916\u90e8\u64ad\u653e\u5668"

    .line 122
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 123
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 120
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    :cond_1
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isForceOpenThirdPartyPlayer()Z

    move-result v0

    const v1, 0x7f10001d

    if-eqz v0, :cond_2

    .line 126
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x6

    .line 127
    invoke-virtual {v0, v2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 128
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 129
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 126
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 131
    :cond_2
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x2

    .line 132
    invoke-virtual {v0, v2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 133
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 134
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 131
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportDtsPassThrough()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 136
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x3

    .line 137
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f10003a

    .line 138
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 139
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 136
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    :cond_3
    :goto_0
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x4

    .line 143
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f100130

    .line 144
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 145
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 142
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # [MOD] 添加 Auto Resume 设置项 (id=7)
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v1, 0x7
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object v0
    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v1, "\u81ea\u52a8\u7eed\u64ad"
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object v0
    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object v0
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # [MOD] 添加崩溃日志开关 (id=8)
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V
    const-wide/16 v1, 0x8
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object v0
    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    const-string v1, "\u5d29\u6e83\u65e5\u5fd7"
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;
    move-result-object v0
    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;
    move-result-object v0
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private updateValue()V
    .locals 8

    .line 149
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction;

    .line 150
    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v2

    long-to-int v3, v2

    const-string v2, "pass_through_auto"

    const-string v4, "pass_through_disable"

    const v5, 0x7f100103

    const v6, 0x7f100025

    const v7, 0x7f100101

    # [MOD] id=10 主页排序 description
    const/16 v4, 0xa
    if-ne v3, v4, :cond_mod_uv_not_10
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getHomePageSort()Ljava/lang/String;
    move-result-object v4
    const-string v2, "recently_watched"
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :cond_mod_uv_added
    const-string v2, "\u6700\u8fd1\u89c2\u770b"
    goto :goto_mod_uv_sort_set
    :cond_mod_uv_added
    const-string v2, "\u6700\u8fd1\u6dfb\u52a0"
    :goto_mod_uv_sort_set
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V
    # 重置寄存器类型避免合并点冲突
    const-string v2, "pass_through_auto"
    const-string v4, "pass_through_disable"
    goto/16 :goto_0
    :cond_mod_uv_not_10
    # 重置 v4 为原始类型（被上面 const/16 0xa 污染为 int）
    const-string v4, "pass_through_disable"

    packed-switch v3, :pswitch_data_0

    goto :goto_0

    .line 191
    :pswitch_0
    invoke-virtual {p0, v7}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 192
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getAC3PassThroughThirdPartySetting()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "pass_through_enable"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 194
    :cond_0
    invoke-virtual {p0, v5}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 197
    :cond_1
    invoke-virtual {p0, v7}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 200
    :goto_1
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    # [MOD] 显示当前选择的外部播放器名称
    :pswitch_1
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getExternalPlayer()Ljava/lang/String;
    move-result-object v2

    # 映射偏好值到显示名
    const-string v3, "mx_pro"
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_uv1
    const-string v2, "MX Player Pro"
    goto :goto_uv_set

    :cond_uv1
    const-string v3, "mx_free"
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_uv2
    const-string v2, "MX Player Free"
    goto :goto_uv_set

    :cond_uv2
    const-string v3, "vlc"
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_uv3
    const-string v2, "VLC"
    goto :goto_uv_set

    :cond_uv3
    const-string v3, "nplayer"
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_uv4
    const-string v2, "nPlayer"
    goto :goto_uv_set

    :cond_uv4
    const-string v3, "mpv"
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_uv5
    const-string v2, "mpv"
    goto :goto_uv_set

    :cond_uv5
    const-string v3, "system_default"
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_uv6
    const-string v2, "\u7cfb\u7edf\u9ed8\u8ba4"
    goto :goto_uv_set

    :cond_uv6
    const-string v2, "\u81ea\u52a8"

    :goto_uv_set
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 183
    :pswitch_2
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->displayUnWatchMark()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    const v5, 0x7f100101

    :goto_3
    invoke-virtual {p0, v5}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 171
    :pswitch_3
    invoke-virtual {p0, v6}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 172
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getDtsPassThroughSetting()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_4

    .line 177
    :cond_4
    invoke-virtual {p0, v7}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    .line 174
    :cond_5
    invoke-virtual {p0, v6}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 180
    :goto_4
    invoke-virtual {v1, v3}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 159
    :pswitch_4
    invoke-virtual {p0, v6}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 160
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getAC3PassThroughSetting()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_5

    .line 165
    :cond_6
    invoke-virtual {p0, v7}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    .line 162
    :cond_7
    invoke-virtual {p0, v6}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 168
    :goto_5
    invoke-virtual {v1, v3}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 156
    :pswitch_5
    invoke-static {}, Lcom/synology/dsvideo/Utils;->getPlayQualityString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 152
    :pswitch_6
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->enableTranscode()Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_6

    :cond_8
    const v5, 0x7f100101

    :goto_6
    invoke-virtual {p0, v5}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 153
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_9
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_7
        :pswitch_8
    .end packed-switch

    # [MOD] id=7: Auto Resume description
    :pswitch_7
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getAutoResume()Z
    move-result v2
    if-eqz v2, :cond_ar_off
    invoke-virtual {p0, v5}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;
    move-result-object v2
    goto :goto_ar_set
    :cond_ar_off
    invoke-virtual {p0, v7}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;
    move-result-object v2
    :goto_ar_set
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V
    goto/16 :goto_0

    # [MOD] id=8: 崩溃日志 description
    :pswitch_8
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isCrashLogEnabled()Z
    move-result v2
    if-eqz v2, :cond_cl_off
    invoke-virtual {p0, v5}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;
    move-result-object v2
    goto :goto_cl_set
    :cond_cl_off
    invoke-virtual {p0, v7}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;
    move-result-object v2
    :goto_cl_set
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V
    goto/16 :goto_0

.end method


# virtual methods
.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 0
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

    .line 68
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->addActions(Ljava/util/List;)V

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f10012e

    .line 59
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 62
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f080092

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 63
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 73
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 74
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    # [MOD] id=10 不在 packed-switch 连续范围内，先单独检查
    const/16 v1, 0xa
    if-ne p1, v1, :cond_mod_not_10
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;
    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$HomePageSortSettingFragment;-><init>()V
    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I
    goto :goto_0
    :cond_mod_not_10

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 94
    :pswitch_0
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AC3PassThroughThirdPartySettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AC3PassThroughThirdPartySettingFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    # [MOD] 打开外部播放器选择页面
    :pswitch_1
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$ExternalPlayerSettingFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    .line 88
    :pswitch_2
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$UnwatchMarkSettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$UnwatchMarkSettingFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    .line 85
    :pswitch_3
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$DtsPassthrouthSettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$DtsPassthrouthSettingFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    .line 82
    :pswitch_4
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AC3PassthrouthSettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AC3PassthrouthSettingFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    .line 79
    :pswitch_5
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    .line 76
    :pswitch_6
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$TranscodeSettingFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$TranscodeSettingFragment;-><init>()V

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    # [MOD] id=7: Auto Resume 设置
    :pswitch_7
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;
    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$AutoResumeSettingFragment;-><init>()V
    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    # [MOD] id=8: 崩溃日志 — 打开子设置页
    :pswitch_8
    new-instance p1, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;
    invoke-direct {p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$CrashLogSettingFragment;-><init>()V
    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method public onResume()V
    .locals 1

    .line 101
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 103
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->addActions(Ljava/util/List;)V

    .line 104
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->setActions(Ljava/util/List;)V

    .line 105
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$VideoSettingFragment;->updateValue()V

    return-void
.end method
