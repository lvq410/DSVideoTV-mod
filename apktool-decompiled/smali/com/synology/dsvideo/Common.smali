.class public Lcom/synology/dsvideo/Common;
.super Ljava/lang/Object;
.source "Common.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/Common$VideoType;,
        Lcom/synology/dsvideo/Common$VideoCategory;
    }
.end annotation


# static fields
.field public static final AMAZON_FEATURE_FIRE_TV:Ljava/lang/String; = "amazon.hardware.fire_tv"

.field public static final COLLECTION:Ljava/lang/String; = "collection"

.field public static final FILE_DOWNLOAD:Ljava/lang/String; = "file_download"

.field public static final HOME_VIDEO:Ljava/lang/String; = "home_video"

.field public static final MOVIE:Ljava/lang/String; = "movie"

.field public static final TVSHOW:Ljava/lang/String; = "tvshow"

.field public static final TV_RECORD:Ljava/lang/String; = "tv_record"

# [MOD] 播放进度即时更新信号字段
.field public static sPendingWatchUpdate:Z

.field public static sUpdatedFileId:Ljava/lang/String;

.field public static sUpdatedRatio:F

# [MOD] 主页排序变更标志
.field public static sHomePageSortChanged:Z

# [MOD] 自动播放切下一集后保存的 VideoItem.id，供 TVShowDetailsFragment.onResume 切换焦点用
.field public static sLastAutoPlayedVideoId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType(Ljava/lang/String;)Lcom/synology/dsvideo/Common$VideoType;
    .locals 2

    .line 58
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 59
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "tv_record"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string v0, "home_video"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "movie"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_3
    const-string v0, "tvshow"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_4
    const-string v0, "file_download"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_5
    const-string v0, "collection"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 73
    sget-object p0, Lcom/synology/dsvideo/Common$VideoType;->MOVIE:Lcom/synology/dsvideo/Common$VideoType;

    return-object p0

    .line 67
    :pswitch_0
    sget-object p0, Lcom/synology/dsvideo/Common$VideoType;->TV_RECORD:Lcom/synology/dsvideo/Common$VideoType;

    return-object p0

    .line 65
    :pswitch_1
    sget-object p0, Lcom/synology/dsvideo/Common$VideoType;->HOME_VIDEO:Lcom/synology/dsvideo/Common$VideoType;

    return-object p0

    .line 61
    :pswitch_2
    sget-object p0, Lcom/synology/dsvideo/Common$VideoType;->MOVIE:Lcom/synology/dsvideo/Common$VideoType;

    return-object p0

    .line 63
    :pswitch_3
    sget-object p0, Lcom/synology/dsvideo/Common$VideoType;->TVSHOW:Lcom/synology/dsvideo/Common$VideoType;

    return-object p0

    .line 71
    :pswitch_4
    sget-object p0, Lcom/synology/dsvideo/Common$VideoType;->DOWNLOAD:Lcom/synology/dsvideo/Common$VideoType;

    return-object p0

    .line 69
    :pswitch_5
    sget-object p0, Lcom/synology/dsvideo/Common$VideoType;->COLLECTION:Lcom/synology/dsvideo/Common$VideoType;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x67ca5162 -> :sswitch_5
        -0x43f99015 -> :sswitch_4
        -0x33592781 -> :sswitch_3
        0x6343f30 -> :sswitch_2
        0x4a04091b -> :sswitch_1
        0x7a8364ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
