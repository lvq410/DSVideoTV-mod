.class public Lcom/synology/dsvideo/net/VideoStation2API;
.super Ljava/lang/Object;
.source "VideoStation2API.java"


# static fields
.field public static final SYNO_VIDEOSTATION2_COLLECTION:Ljava/lang/String; = "SYNO.VideoStation2.Collection"

.field public static final SYNO_VIDEOSTATION2_FILE:Ljava/lang/String; = "SYNO.VideoStation2.File"

.field public static final SYNO_VIDEOSTATION2_HOMEVIDEO:Ljava/lang/String; = "SYNO.VideoStation2.HomeVideo"

.field public static final SYNO_VIDEOSTATION2_MOVIE:Ljava/lang/String; = "SYNO.VideoStation2.Movie"

.field public static final SYNO_VIDEOSTATION2_PARENTALCONTROL:Ljava/lang/String; = "SYNO.VideoStation2.ParentalControl"

.field public static final SYNO_VIDEOSTATION2_STREAMING:Ljava/lang/String; = "SYNO.VideoStation2.Streaming"

.field public static final SYNO_VIDEOSTATION2_SUBTITLE:Ljava/lang/String; = "SYNO.VideoStation2.Subtitle"

.field public static final SYNO_VIDEOSTATION2_TVRECORDING:Ljava/lang/String; = "SYNO.VideoStation2.TVRecording"

.field public static final SYNO_VIDEOSTATION2_TVSHOW:Ljava/lang/String; = "SYNO.VideoStation2.TVShow"

.field public static final SYNO_VIDEOSTATION2_TVSHOWEPISODE:Ljava/lang/String; = "SYNO.VideoStation2.TVShowEpisode"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getApiNameByVideoType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 21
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
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "home_video"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "tvshow_episode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_3
    const-string v0, "movie"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "tvshow"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    const-string p0, "SYNO.VideoStation2.Movie"

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const-string p0, "SYNO.VideoStation2.TVRecording"

    goto :goto_1

    :pswitch_1
    const-string p0, "SYNO.VideoStation2.HomeVideo"

    goto :goto_1

    :pswitch_2
    const-string p0, "SYNO.VideoStation2.TVShowEpisode"

    goto :goto_1

    :pswitch_3
    const-string p0, "SYNO.VideoStation2.TVShow"

    :goto_1
    :pswitch_4
    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x33592781 -> :sswitch_4
        0x6343f30 -> :sswitch_3
        0x42c34e3b -> :sswitch_2
        0x4a04091b -> :sswitch_1
        0x7a8364ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
