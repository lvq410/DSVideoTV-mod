.class public Lcom/synology/dsvideo/net/VideoStationAPI;
.super Ljava/lang/Object;
.source "VideoStationAPI.java"


# static fields
.field public static final SYNO_DTV_CHANNEL:Ljava/lang/String; = "SYNO.DTV.Channel"

.field public static final SYNO_DTV_CHANNELSCAN:Ljava/lang/String; = "SYNO.DTV.ChannelScan"

.field public static final SYNO_DTV_CONTROLLER:Ljava/lang/String; = "SYNO.DTV.Controller"

.field public static final SYNO_DTV_PROGRAM:Ljava/lang/String; = "SYNO.DTV.Program"

.field public static final SYNO_DTV_SCHEDULE:Ljava/lang/String; = "SYNO.DTV.Schedule"

.field public static final SYNO_DTV_STREAMING:Ljava/lang/String; = "SYNO.DTV.Streaming"

.field public static final SYNO_DTV_TUNER:Ljava/lang/String; = "SYNO.DTV.Tuner"

.field public static final SYNO_VIDEOCONTROLLER_DEVICE:Ljava/lang/String; = "SYNO.VideoController.Device"

.field public static final SYNO_VIDEOCONTROLLER_PASSWORD:Ljava/lang/String; = "SYNO.VideoController.Password"

.field public static final SYNO_VIDEOCONTROLLER_PLAYBACK:Ljava/lang/String; = "SYNO.VideoController.Playback"

.field public static final SYNO_VIDEOCONTROLLER_VOLUMN:Ljava/lang/String; = "SYNO.VideoController.Volume"

.field public static final SYNO_VIDEOSTATION_ACROSSLIBRARY:Ljava/lang/String; = "SYNO.VideoStation.AcrossLibrary"

.field public static final SYNO_VIDEOSTATION_AUDIOTRACK:Ljava/lang/String; = "SYNO.VideoStation.AudioTrack"

.field public static final SYNO_VIDEOSTATION_BACKDROP:Ljava/lang/String; = "SYNO.VideoStation.Backdrop"

.field public static final SYNO_VIDEOSTATION_COLLECTION:Ljava/lang/String; = "SYNO.VideoStation.Collection"

.field public static final SYNO_VIDEOSTATION_FOLDER:Ljava/lang/String; = "SYNO.VideoStation.Folder"

.field public static final SYNO_VIDEOSTATION_HOMEVIDEO:Ljava/lang/String; = "SYNO.VideoStation.HomeVideo"

.field public static final SYNO_VIDEOSTATION_INFO:Ljava/lang/String; = "SYNO.VideoStation.Info"

.field public static final SYNO_VIDEOSTATION_LIBRARY:Ljava/lang/String; = "SYNO.VideoStation.Library"

.field public static final SYNO_VIDEOSTATION_METADATA:Ljava/lang/String; = "SYNO.VideoStation.Metadata"

.field public static final SYNO_VIDEOSTATION_MOVIE:Ljava/lang/String; = "SYNO.VideoStation.Movie"

.field public static final SYNO_VIDEOSTATION_OFFLINE_CONVERSION:Ljava/lang/String; = "SYNO.VideoStation.OfflineConversion"

.field public static final SYNO_VIDEOSTATION_POSTER:Ljava/lang/String; = "SYNO.VideoStation.Poster"

.field public static final SYNO_VIDEOSTATION_RATING:Ljava/lang/String; = "SYNO.VideoStation.Rating"

.field public static final SYNO_VIDEOSTATION_SHARING:Ljava/lang/String; = "SYNO.VideoStation.Sharing"

.field public static final SYNO_VIDEOSTATION_STREAMING:Ljava/lang/String; = "SYNO.VideoStation.Streaming"

.field public static final SYNO_VIDEOSTATION_SUBTITLE:Ljava/lang/String; = "SYNO.VideoStation.Subtitle"

.field public static final SYNO_VIDEOSTATION_TVRECORDING:Ljava/lang/String; = "SYNO.VideoStation.TVRecording"

.field public static final SYNO_VIDEOSTATION_TVSHOW:Ljava/lang/String; = "SYNO.VideoStation.TVShow"

.field public static final SYNO_VIDEOSTATION_TVSHOWEPISODE:Ljava/lang/String; = "SYNO.VideoStation.TVShowEpisode"

.field public static final SYNO_VIDEOSTATION_VIDEO:Ljava/lang/String; = "SYNO.VideoStation.Video"

.field public static final SYNO_VIDEOSTATION_WATCHSTATUS:Ljava/lang/String; = "SYNO.VideoStation.WatchStatus"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getApiNameByVideoType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 50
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
    const-string p0, "SYNO.VideoStation.Movie"

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const-string p0, "SYNO.VideoStation.TVRecording"

    goto :goto_1

    :pswitch_1
    const-string p0, "SYNO.VideoStation.HomeVideo"

    goto :goto_1

    :pswitch_2
    const-string p0, "SYNO.VideoStation.TVShowEpisode"

    goto :goto_1

    :pswitch_3
    const-string p0, "SYNO.VideoStation.TVShow"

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
