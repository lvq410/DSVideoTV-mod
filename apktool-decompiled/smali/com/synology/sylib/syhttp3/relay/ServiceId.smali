.class public Lcom/synology/sylib/syhttp3/relay/ServiceId;
.super Ljava/lang/Object;
.source "ServiceId.java"


# static fields
.field public static final AUDIO_HTTP:Ljava/lang/String; = "audio_http"

.field public static final AUDIO_HTTPS:Ljava/lang/String; = "audio_https"

.field public static final CLOUDSTATION:Ljava/lang/String; = "cloudstation"

.field public static final DSM:Ljava/lang/String; = "dsm"

.field public static final DSM_HTTPS:Ljava/lang/String; = "dsm_https"

.field public static final HTTPS:Ljava/lang/String; = "https"

.field public static final PHOTO_HTTP:Ljava/lang/String; = "photo_http"

.field public static final PHOTO_HTTPS:Ljava/lang/String; = "photo_https"

.field public static final WEBDAV_HTTP:Ljava/lang/String; = "webdav_http"

.field public static final WEBDAV_HTTPS:Ljava/lang/String; = "webdavs_https"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getProtocol(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 17
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "https"

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "audio_http"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_1
    const-string v0, "photo_https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "audio_https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_3
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_4
    const-string v0, "dsm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_1

    :sswitch_5
    const-string v0, "photo_http"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x7

    goto :goto_1

    :sswitch_6
    const-string v0, "webdavs_https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_7
    const-string v0, "webdav_http"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_8
    const-string v0, "dsm_https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_9
    const-string v0, "cloudstation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_1

    if-eq p0, v5, :cond_1

    if-eq p0, v4, :cond_1

    if-eq p0, v3, :cond_1

    if-eq p0, v2, :cond_1

    const-string p0, "http"

    return-object p0

    :cond_1
    return-object v1

    :sswitch_data_0
    .sparse-switch
        -0x63d152a1 -> :sswitch_9
        -0x3d09d4d6 -> :sswitch_8
        -0x388b333e -> :sswitch_7
        -0x30935546 -> :sswitch_6
        -0x1e466d8b -> :sswitch_5
        0x185be -> :sswitch_4
        0x5f008eb -> :sswitch_3
        0x2e2f4f42 -> :sswitch_2
        0x5578bc9e -> :sswitch_1
        0x5c541b51 -> :sswitch_0
    .end sparse-switch
.end method
