.class public abstract Lcom/synology/sylib/util/VersionUtil;
.super Ljava/lang/Object;
.source "VersionUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isAndroid5()Z
    .locals 1

    const/16 v0, 0x15

    .line 24
    invoke-static {v0}, Lcom/synology/sylib/util/VersionUtil;->isAtLeastVersion(I)Z

    move-result v0

    return v0
.end method

.method public static isAtLeastVersion(I)Z
    .locals 1

    .line 35
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isKitkat()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
