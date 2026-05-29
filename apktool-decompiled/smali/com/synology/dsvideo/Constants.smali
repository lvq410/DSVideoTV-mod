.class public Lcom/synology/dsvideo/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field public static final ACTION_UPDATE_SELECTED_AUDIO:Ljava/lang/String; = "action_update_selected_audio"

.field public static final ACTION_UPDATE_SELECTED_SUBTITLE:Ljava/lang/String; = "action_update_selected_subtitle"

.field public static final ACTION_UPDATE_SUBTITLE_OFFSET:Ljava/lang/String; = "action_update_subtitle_offset"

.field public static final ACTION_UPDATE_SUBTITLE_STYLE:Ljava/lang/String; = "action_update_subtitle_style"

.field public static final ACTION_UPDATE_VIEW:Ljava/lang/String; = "action_update_view"

.field public static final ADMIN_HTTPS_PORT:I = 0x1389

.field public static final ADMIN_HTTP_PORT:I = 0x1388

.field public static final BLACKLIST_DEVICE_FOR_DTS:[Ljava/lang/String;

.field public static final CODEC_AC3:Ljava/lang/String; = "ac3"

.field public static final CODEC_DTS:Ljava/lang/String; = "dts"

.field public static final COLLECTION_ID:Ljava/lang/String; = "collection_id"

.field public static final COLLECTION_IDS:Ljava/lang/String; = "collection_ids"

.field public static final KEY_SORT_ORDER:Ljava/lang/String; = "sort_order"

.field public static final KEY_SORT_TYPE:Ljava/lang/String; = "sort_type"

.field public static final LIBRARY:Ljava/lang/String; = "library"

.field public static final LIBRARY_ID:Ljava/lang/String; = "library_id"

.field public static final LOGOUT:Ljava/lang/String; = "logout"

.field public static final PASS_THROUGH_AUTO:Ljava/lang/String; = "pass_through_auto"

.field public static final PASS_THROUGH_DISABLE:Ljava/lang/String; = "pass_through_disable"

.field public static final PASS_THROUGH_ENABLE:Ljava/lang/String; = "pass_through_enable"

.field public static final PLAYABLE_FORMAT_FOR_EXOPLAYER:[Ljava/lang/String;

.field public static final POSITION:Ljava/lang/String; = "position"

.field public static final POSTER_URL:Ljava/lang/String; = "poster_url"

.field public static final PREFERENCE_NAME:Ljava/lang/String; = "Preference"

.field public static final QUALITY:Ljava/lang/String; = "quality"

.field public static final QUALITY_HD_HIGH:Ljava/lang/String; = "hd_high"

.field public static final QUALITY_HD_LOW:Ljava/lang/String; = "hd_low"

.field public static final QUALITY_HD_MEDIUM:Ljava/lang/String; = "hd_medium"

.field public static final QUALITY_HIGH:Ljava/lang/String; = "high"

.field public static final QUALITY_LOW:Ljava/lang/String; = "low"

.field public static final QUALITY_LOW_THRESHOLD:I = 0x80000

.field public static final QUALITY_MEDIUM:Ljava/lang/String; = "medium"

.field public static final QUALITY_MEDIUM_THRESHOLD:I = 0x200000

.field public static final RECORDING_GROUP_TYPE_CHANNEL:Ljava/lang/String; = "group_channel"

.field public static final RECORDING_GROUP_TYPE_PROGRAM:Ljava/lang/String; = "group_program"

.field public static final REFRESH:Ljava/lang/String; = "refresh"

.field public static final STREAM_FORMAT_HLS:Ljava/lang/String; = "hls"

.field public static final STREAM_FORMAT_HLS_REMUX:Ljava/lang/String; = "hls_remux"

.field public static final STREAM_FORMAT_RAW:Ljava/lang/String; = "raw"

.field public static final TAG:Ljava/lang/String; = "tag"

.field public static final TVSHOW_ID:Ljava/lang/String; = "tvshow_id"

.field public static final UNSUPPORT_CODEC_FOR_EXOPLAYER:[Ljava/lang/String;

.field public static final UNSUPPORT_PROFILE_FOR_EXOPLAYER:[Ljava/lang/String;

.field public static final VIDEO_CATEGORY_ALL:Ljava/lang/String; = "all"

.field public static final VIDEO_CATEGORY_RECENTLY_ADDED:Ljava/lang/String; = "recently_added"

.field public static final VIDEO_CATEGORY_RECENTLY_RELEASE:Ljava/lang/String; = "recently_release"

.field public static final VIDEO_CATEGORY_RECENTLY_WATCHED:Ljava/lang/String; = "recently_watched"

.field public static final VIDEO_FILE:Ljava/lang/String; = "video_file"

.field public static final VIDEO_FILES:Ljava/lang/String; = "video_files"

.field public static final VIDEO_ID:Ljava/lang/String; = "video_id"

.field public static final VIDEO_TYPE:Ljava/lang/String; = "video_type"

.field public static final VIDEO_TYPE_HOME_VIDEO:Ljava/lang/String; = "home_video"

.field public static final VIDEO_TYPE_MOVIE:Ljava/lang/String; = "movie"

.field public static final VIDEO_TYPE_TVSHOW:Ljava/lang/String; = "tvshow"

.field public static final VIDEO_TYPE_TVSHOW_EPISODE:Ljava/lang/String; = "tvshow_episode"

.field public static final VIDEO_TYPE_TV_RECORD:Ljava/lang/String; = "tv_record"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "mp4"

    const-string v1, "webm"

    const-string v2, "matroska"

    .line 69
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/synology/dsvideo/Constants;->PLAYABLE_FORMAT_FOR_EXOPLAYER:[Ljava/lang/String;

    const-string v0, "High 10"

    .line 70
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/synology/dsvideo/Constants;->UNSUPPORT_PROFILE_FOR_EXOPLAYER:[Ljava/lang/String;

    const-string v0, "hevc"

    .line 71
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/synology/dsvideo/Constants;->UNSUPPORT_CODEC_FOR_EXOPLAYER:[Ljava/lang/String;

    const-string v0, "MIBOX3"

    .line 73
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/synology/dsvideo/Constants;->BLACKLIST_DEVICE_FOR_DTS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
