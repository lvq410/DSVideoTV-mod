.class public Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;
.super Ljava/lang/Object;
.source "SettingsGirdFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/SettingsGirdFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SettingItem"
.end annotation


# static fields
.field public static final TYPE_LOGIN_INFO:I = 0x0

.field public static final TYPE_SUBTITLE_SETTING:I = 0x2

.field public static final TYPE_VIDEO_SETTING:I = 0x1


# instance fields
.field private mIconRes:I

.field private mTitle:Ljava/lang/String;

.field private mType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    iput p2, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mType:I

    if-eqz p2, :cond_2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x2

    if-eq p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const p2, 0x7f080091

    .line 136
    iput p2, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mIconRes:I

    const p2, 0x7f10012d

    .line 137
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mTitle:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const p2, 0x7f080092

    .line 132
    iput p2, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mIconRes:I

    const p2, 0x7f10012e

    .line 133
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mTitle:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const p2, 0x7f08008e

    .line 128
    iput p2, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mIconRes:I

    const p2, 0x7f1000e8

    .line 129
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mTitle:Ljava/lang/String;

    :goto_0
    return-void
.end method


# virtual methods
.method public getIconRes()I
    .locals 1

    .line 147
    iget v0, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mIconRes:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 143
    iget v0, p0, Lcom/synology/dsvideo/ui/SettingsGirdFragment$SettingItem;->mType:I

    return v0
.end method
