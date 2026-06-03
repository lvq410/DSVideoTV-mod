.class public Lcom/synology/dsvideo/PlayControlHelper;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;,
        Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;,
        Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;,
        Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;,
        Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;,
        Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;,
        Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;,
        Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;
    }
.end annotation


# static fields
.field private static final REQUEST_CODE_MXPLAYER:I = 0x54d

.field private static final REQUEST_CODE_OTHER_PLAYER:I = 0x54e

.field private static final REQUEST_CODE_VLC:I = 0x54f

.field private static sInstance:Lcom/synology/dsvideo/PlayControlHelper;


# instance fields
.field private mAudioTrackTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/AudioTrackVo;",
            ">;"
        }
    .end annotation
.end field

.field private mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mCloseStreamTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private mCollectionId:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mDownloadSubtitleTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private mFragment:Landroid/support/v4/app/Fragment;

.field private mGetAudioTrackListener:Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;

.field private mGetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;",
            ">;"
        }
    .end annotation
.end field

.field private mInfoLoaded:Z

.field private mIsAudioTrackReady:Z

.field private mIsAudioTrackSelectByUser:Z

.field private mIsPlaybackSettingReady:Z

.field private mIsSubtitleReady:Z

.field private mIsTrackInfoReady:Z

.field private mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

.field private mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/StreamInfoVo;",
            ">;"
        }
    .end annotation
.end field

.field private mPlayPending:Z

.field private mPlayPositionMilliSecs:J

.field private mPlaybackSettingVo:Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;

.field private mPreviousSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

.field private mRelatedVideoInitIndex:I

.field private mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;"
        }
    .end annotation
.end field

.field private mSearchSubs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/SubtitleSearchItem;",
            ">;"
        }
    .end annotation
.end field

.field private mSearchSubtitleTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;",
            ">;"
        }
    .end annotation
.end field

.field private mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

.field private mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

.field private mSelectedSubtitle:Lcom/synology/dsvideo/model/SubtitleItem;

.field private mSetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private mStreamInfoVo:Lcom/synology/dsvideo/model/vo/StreamInfoVo;

.field private mSubtitleItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/SubtitleItem;",
            ">;"
        }
    .end annotation
.end field

.field private mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
            ">;>;"
        }
    .end annotation
.end field

.field private mSubtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private mTVShowId:Ljava/lang/String;

.field private mTrackInfoTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/TrackInfoVo;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoCodecProfile:Ljava/lang/String;

.field private mVideoId:Ljava/lang/String;

.field private mVideoInfoTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

.field private mVideoType:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPending:Z

    .line 79
    iput v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideoInitIndex:I

    .line 149
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoId:Ljava/lang/String;

    .line 150
    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    .line 151
    iput-object p3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mTVShowId:Ljava/lang/String;

    .line 152
    iput-object p4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCollectionId:Ljava/lang/String;

    .line 153
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getSubtitles()V

    return-void
.end method

.method static synthetic access$1100(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getTrackInfo()V

    return-void
.end method

.method static synthetic access$1200(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCollectionId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/synology/dsvideo/PlayControlHelper;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->createNewListWithoutSelf(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mTVShowId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1502(Lcom/synology/dsvideo/PlayControlHelper;I)I
    .locals 0

    .line 44
    iput p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideoInitIndex:I

    return p1
.end method

.method static synthetic access$1600(Lcom/synology/dsvideo/PlayControlHelper;)[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/synology/dsvideo/PlayControlHelper;[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->selectDefaultAudioTrack()V

    return-void
.end method

.method static synthetic access$1802(Lcom/synology/dsvideo/PlayControlHelper;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsAudioTrackReady:Z

    return p1
.end method

.method static synthetic access$1900(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mGetAudioTrackListener:Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/synology/dsvideo/PlayControlHelper;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPending:Z

    return p0
.end method

.method static synthetic access$2102(Lcom/synology/dsvideo/PlayControlHelper;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsTrackInfoReady:Z

    return p1
.end method

.method static synthetic access$2202(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoCodecProfile:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2302(Lcom/synology/dsvideo/PlayControlHelper;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitles:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$2400(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->createSubs()V

    return-void
.end method

.method static synthetic access$2500(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->setDefaultSubtitle()V

    return-void
.end method

.method static synthetic access$2602(Lcom/synology/dsvideo/PlayControlHelper;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsSubtitleReady:Z

    return p1
.end method

.method static synthetic access$2702(Lcom/synology/dsvideo/PlayControlHelper;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSearchSubs:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$2800(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->openStream()V

    return-void
.end method

.method static synthetic access$2900(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/StreamInfoVo;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mStreamInfoVo:Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    return-object p0
.end method

.method static synthetic access$2902(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/vo/StreamInfoVo;)Lcom/synology/dsvideo/model/vo/StreamInfoVo;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mStreamInfoVo:Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    return-object p1
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->notifyOpenStreamSuccess()V

    return-void
.end method

.method static synthetic access$302(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/VideoItem;)Lcom/synology/dsvideo/model/VideoItem;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->notifyOpenStreamFail()V

    return-void
.end method

.method static synthetic access$3200(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->openRawStream()V

    return-void
.end method

.method static synthetic access$3300(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/content/Context;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$3400(Lcom/synology/dsvideo/PlayControlHelper;ZZZ)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Lcom/synology/dsvideo/PlayControlHelper;->openHLSStream(ZZZ)V

    return-void
.end method

.method static synthetic access$3500(Lcom/synology/dsvideo/PlayControlHelper;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->handleNotSupportAudioTrack(I)V

    return-void
.end method

.method static synthetic access$3600(Lcom/synology/dsvideo/PlayControlHelper;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->handleParentControlError(I)V

    return-void
.end method

.method static synthetic access$3700(Lcom/synology/dsvideo/PlayControlHelper;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->openRemuxStream(Z)V

    return-void
.end method

.method static synthetic access$3800(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/PlayControlHelper;->showError(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method static synthetic access$3900(Lcom/synology/dsvideo/PlayControlHelper;ZZ)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/PlayControlHelper;->openRemuxStream(ZZ)V

    return-void
.end method

.method static synthetic access$4000(Lcom/synology/dsvideo/PlayControlHelper;)Z
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->canTranscode()Z

    move-result p0

    return p0
.end method

.method static synthetic access$402(Lcom/synology/dsvideo/PlayControlHelper;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mInfoLoaded:Z

    return p1
.end method

.method static synthetic access$4100(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPreviousSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    return-object p0
.end method

.method static synthetic access$4200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    return-object p0
.end method

.method static synthetic access$4300(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    return-object p0
.end method

.method static synthetic access$4400(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->askResumeWatchStatus()V

    return-void
.end method

.method static synthetic access$4502(Lcom/synology/dsvideo/PlayControlHelper;J)J
    .locals 0

    .line 44
    iput-wide p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J

    return-wide p1
.end method

.method static synthetic access$4600(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->updateVideoAndFileWatchRatio(Lcom/synology/dsvideo/model/VideoItem;)V

    return-void
.end method

.method static synthetic access$4700(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/SubtitleItem;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedSubtitle:Lcom/synology/dsvideo/model/SubtitleItem;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mFragment:Landroid/support/v4/app/Fragment;

    return-object p0
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem$File;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    return-object p0
.end method

.method static synthetic access$702(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;)Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlaybackSettingVo:Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;

    return-object p1
.end method

.method static synthetic access$802(Lcom/synology/dsvideo/PlayControlHelper;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsPlaybackSettingReady:Z

    return p1
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracksFromDS()V

    return-void
.end method

.method private askResumeWatchStatus()V
    .locals 3

    .line 1249
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getWatchedRatio()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getWatchedRatio()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    # [MOD] 自动续播：开启时直接设置位置并打开流，不弹确认框
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getAutoResume()Z
    move-result v0
    if-eqz v0, :cond_show_dialog

    # 自动续播：设置播放位置（int 乘法避免 wide 寄存器不足）
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getPosition()I
    move-result v0
    const/16 v1, 0x3e8
    mul-int/2addr v0, v1
    int-to-long v0, v0
    iput-wide v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->openStream()V
    # 重置寄存器类型避免合并点 VerifyError
    const/4 v0, 0x0
    const/4 v1, 0x0
    goto :goto_0

    :cond_show_dialog
    .line 1250
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100121

    .line 1251
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$52;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$52;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    const v2, 0x7f10016c

    .line 1252
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$51;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$51;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    const v2, 0x7f10015a

    .line 1259
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 1264
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1265
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1266
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$53;

    invoke-direct {v1, p0, v0}, Lcom/synology/dsvideo/PlayControlHelper$53;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1271
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto :goto_0

    .line 1273
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->openStream()V

    :goto_0
    return-void
.end method

.method private canExoPlayerPlayRaw()Z
    .locals 6

    .line 1201
    sget-object v0, Lcom/synology/dsvideo/Constants;->PLAYABLE_FORMAT_FOR_EXOPLAYER:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 1202
    iget-object v5, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v5}, Lcom/synology/dsvideo/model/VideoItem$File;->getContainerType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private canTranscode()Z
    .locals 1

    .line 762
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->enableTranscode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->supportTranscode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private canVideoCodecPlayRaw()Z
    .locals 6

    .line 1186
    sget-object v0, Lcom/synology/dsvideo/Constants;->UNSUPPORT_CODEC_FOR_EXOPLAYER:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 1187
    iget-object v5, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v5}, Lcom/synology/dsvideo/model/VideoItem$File;->getVideoCodec()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1192
    :cond_1
    sget-object v0, Lcom/synology/dsvideo/Constants;->UNSUPPORT_PROFILE_FOR_EXOPLAYER:[Ljava/lang/String;

    array-length v1, v0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    .line 1193
    iget-object v5, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoCodecProfile:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method private closeStream(Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V
    .locals 2

    .line 1282
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mStreamInfoVo:Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 1284
    invoke-interface {p1}, Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;->onStreamClosed()V

    :cond_0
    return-void

    .line 1288
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCloseStreamTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_2

    .line 1289
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1291
    :cond_2
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$54;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$54;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCloseStreamTask:Lcom/synology/sylib/net/NetworkTask;

    .line 1297
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$55;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$55;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 1305
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCloseStreamTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$56;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$56;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 1313
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCloseStreamTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public static createInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/PlayControlHelper;
    .locals 1

    .line 135
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/synology/dsvideo/PlayControlHelper;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/synology/dsvideo/PlayControlHelper;->sInstance:Lcom/synology/dsvideo/PlayControlHelper;

    return-object v0
.end method

.method private createNewListWithoutSelf(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;"
        }
    .end annotation

    .line 416
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 417
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 418
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/VideoItem;

    .line 419
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 420
    iput v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideoInitIndex:I

    goto :goto_1

    .line 423
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 425
    :cond_1
    :goto_2
    iget p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideoInitIndex:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_2

    iget p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideoInitIndex:I

    if-lez p1, :cond_2

    add-int/lit8 p1, p1, -0x1

    .line 426
    iput p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideoInitIndex:I

    goto :goto_2

    :cond_2
    return-object v0
.end method

.method private createSubs()V
    .locals 7

    .line 1399
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitles:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 1400
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    .line 1401
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;

    .line 1402
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getSubtitleName()Ljava/lang/String;

    move-result-object v3

    .line 1403
    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    iget-object v5, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v5}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getSubtitleUrlV2(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    .line 1404
    iget-object v5, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    new-instance v6, Lcom/synology/dsvideo/model/SubtitleItem;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2, v3, v4}, Lcom/synology/dsvideo/model/SubtitleItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1406
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportAutoDlSubtitle()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1407
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    const-string v2, "movie"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    const-string v2, "tvshow_episode"

    .line 1408
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    .line 1409
    :cond_2
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isAutoDownloadSubtitle()Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    .line 1411
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    .line 1412
    new-instance v1, Lcom/synology/dsvideo/model/SubtitleItem;

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    const v3, 0x7f100026

    .line 1413
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v4}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getAutoDLSubtitleUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "discover"

    invoke-direct {v1, v4, v2, v3}, Lcom/synology/dsvideo/model/SubtitleItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1412
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method

.method private getAudioTracksFromDS()V
    .locals 3

    .line 561
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTrackTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 562
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 564
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$19;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$19;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTrackTask:Lcom/synology/sylib/net/NetworkTask;

    .line 569
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$20;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$20;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 582
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTrackTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$21;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$21;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 593
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTrackTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getCollectionVideos(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
    .locals 3

    .line 384
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 385
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 387
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    .line 388
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCollectionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/CacheManager;->getCollectionVideoListCache(Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_2

    .line 390
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCollectionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/CacheManager;->getCollectionVideoListCache(Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object v0

    .line 391
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->createNewListWithoutSelf(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;->onGetRelatedVideos(Ljava/util/List;)V

    goto :goto_0

    .line 394
    :cond_1
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$7;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$7;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    .line 399
    new-instance v2, Lcom/synology/dsvideo/PlayControlHelper$8;

    invoke-direct {v2, p0, v0, p1}, Lcom/synology/dsvideo/PlayControlHelper$8;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/CacheManager;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    invoke-virtual {v1, v2}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 407
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$9;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$9;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {p1, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 411
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_2
    :goto_0
    return-void
.end method

.method public static getInstance()Lcom/synology/dsvideo/PlayControlHelper;
    .locals 1

    # [MOD] 进程死亡后 sInstance 为 null 时不再跳转主页，返回 null 让调用方处理
    sget-object v0, Lcom/synology/dsvideo/PlayControlHelper;->sInstance:Lcom/synology/dsvideo/PlayControlHelper;

    return-object v0
.end method

.method private getNearDateVideos(Ljava/lang/String;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
    .locals 1

    .line 493
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 494
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 496
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$16;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$16;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    .line 501
    new-instance p1, Lcom/synology/dsvideo/PlayControlHelper$17;

    invoke-direct {p1, p0, p2}, Lcom/synology/dsvideo/PlayControlHelper$17;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 549
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance p2, Lcom/synology/dsvideo/PlayControlHelper$18;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/PlayControlHelper$18;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {p1, p2}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 553
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {p1, p2, v0}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getPlaybackSettings()V
    .locals 3

    .line 292
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mGetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 293
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 295
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$4;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$4;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mGetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;

    .line 300
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$5;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 309
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mGetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$6;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$6;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 317
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mGetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getRelatedMovies(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
    .locals 2

    .line 432
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 433
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 435
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$10;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$10;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    .line 440
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$11;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$11;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 447
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$12;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$12;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {p1, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 451
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getSubtitles()V
    .locals 3

    .line 662
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 663
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 665
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$25;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$25;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    .line 670
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$26;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$26;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 681
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$27;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$27;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 692
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getTVShowEpisodes(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
    .locals 2

    .line 455
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 456
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 458
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$13;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$13;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    .line 463
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$14;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$14;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 485
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$15;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$15;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {p1, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 489
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getTrackInfo()V
    .locals 3

    .line 633
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mTrackInfoTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 634
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 636
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$22;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$22;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mTrackInfoTask:Lcom/synology/sylib/net/NetworkTask;

    .line 641
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$23;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$23;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 650
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mTrackInfoTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$24;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$24;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 658
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mTrackInfoTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private handleNotSupportAudioTrack(I)V
    .locals 6

    .line 1072
    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsAudioTrackSelectByUser:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracks()[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracks()[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v0

    array-length v0, v0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    goto :goto_1

    .line 1101
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    .line 1102
    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracks()[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1103
    array-length v2, v0

    if-lez v2, :cond_3

    .line 1104
    array-length v2, v0

    .line 1105
    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedAudioTrackNumber()I

    move-result p1

    .line 1106
    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    .line 1108
    aget-object v5, v0, v4

    .line 1109
    invoke-virtual {v5}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1111
    :cond_1
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f100024

    .line 1112
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1113
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/synology/dsvideo/PlayControlHelper$48;

    invoke-direct {v2, p0, v0}, Lcom/synology/dsvideo/PlayControlHelper$48;-><init>(Lcom/synology/dsvideo/PlayControlHelper;[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 1114
    invoke-virtual {v1, v3, p1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1122
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_2

    .line 1073
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getAudioCodec()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1074
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1075
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$46;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$46;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    const v2, 0x7f10016c

    .line 1076
    invoke-virtual {p1, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$45;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$45;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    const v2, 0x7f10015a

    .line 1082
    invoke-virtual {p1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1092
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1093
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 1094
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$47;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$47;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1099
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    :cond_3
    :goto_2
    return-void
.end method

.method private handleParentControlError(I)V
    .locals 2

    .line 1128
    invoke-static {p1}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(I)Ljava/lang/String;

    move-result-object p1

    .line 1129
    invoke-static {p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->newInstance(Ljava/lang/String;)Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

    move-result-object p1

    .line 1130
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$49;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$49;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->setCallback(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;)V

    .line 1141
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const-string v1, "ParentalControlDialogFragment"

    invoke-virtual {p1, v0, v1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->show(Landroid/support/v4/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private isForcedTranscode()Z
    .locals 11

    .line 790
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->canVideoCodecPlayRaw()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 794
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getResolutionX()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 795
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getResolutionY()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    const/4 v0, 0x0

    const-wide v6, 0x4090e00000000000L    # 1080.0

    const-wide/high16 v8, 0x409e000000000000L    # 1920.0

    cmpl-double v10, v2, v4

    if-lez v10, :cond_2

    cmpl-double v10, v2, v8

    if-gtz v10, :cond_3

    cmpl-double v2, v4, v6

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    cmpl-double v10, v4, v8

    if-gtz v10, :cond_3

    cmpl-double v4, v2, v6

    if-lez v4, :cond_1

    :cond_3
    :goto_0
    return v1
.end method

.method private needRemux(Ljava/lang/String;)Z
    .locals 4

    .line 1171
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->supportRemux()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "ac3"

    .line 1174
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/synology/dsvideo/Utils;->isAc3PassThrough()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const-string v3, "dts"

    .line 1175
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/synology/dsvideo/Utils;->isDtsPassThrough()Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-nez v0, :cond_3

    if-eqz p1, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method private needRemuxForThirdPartyPlayer(Ljava/lang/String;)Z
    .locals 1

    .line 1180
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->supportRemux()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ac3"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/synology/dsvideo/Utils;->isAc3PassThroughThirdParty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private needTranscode()Z
    .locals 7

    .line 766
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->canTranscode()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 769
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->isForcedTranscode()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 774
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getFrameBitrate()J

    move-result-wide v3

    .line 775
    invoke-static {}, Lcom/synology/dsvideo/Utils;->getPlayProfile()Ljava/lang/String;

    move-result-object v0

    const-string v5, "hd_medium"

    .line 777
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-wide/32 v5, 0x200000

    cmp-long v0, v3, v5

    if-lez v0, :cond_3

    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const-string v5, "hd_low"

    .line 781
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-wide/32 v5, 0x80000

    cmp-long v0, v3, v5

    if-lez v0, :cond_3

    goto :goto_0

    :cond_3
    :goto_1
    return v1
.end method

.method private notifyOpenStreamFail()V
    .locals 1

    .line 1152
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    if-nez v0, :cond_0

    return-void

    .line 1155
    :cond_0
    invoke-interface {v0}, Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;->onStreamOpenFailed()V

    return-void
.end method

.method private notifyOpenStreamSuccess()V
    .locals 2

    .line 1145
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mStreamInfoVo:Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    if-nez v1, :cond_0

    goto :goto_0

    .line 1148
    :cond_0
    invoke-interface {v1, v0}, Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;->onStreamOpened(Lcom/synology/dsvideo/model/vo/StreamInfoVo;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private notifySubtitleChanged()V
    .locals 2

    .line 1474
    new-instance v0, Landroid/content/Intent;

    const-string v1, "action_update_selected_subtitle"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1475
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    return-void
.end method

.method private openExoPlayer()V
    .locals 4

    .line 1506
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1507
    new-instance v1, Lcom/synology/dsvideo/model/Video$VideoBuilder;

    invoke-direct {v1}, Lcom/synology/dsvideo/model/Video$VideoBuilder;-><init>()V

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    .line 1508
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->id(J)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    .line 1509
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getDisplayTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->title(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    .line 1510
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->description(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    .line 1511
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->category(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    .line 1512
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->cardImageUrl(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    .line 1513
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->bgImageUrl(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;

    move-result-object v1

    .line 1514
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->build()Lcom/synology/dsvideo/model/Video;

    move-result-object v1

    const-string v2, "Video"

    .line 1515
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "collection_id"

    .line 1516
    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCollectionId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "tvshow_id"

    .line 1517
    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mTVShowId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1518
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v1, v0}, Landroid/support/v4/app/Fragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private openHLSStream(ZZZ)V
    .locals 3

    .line 835
    invoke-static {}, Lcom/synology/dsvideo/Utils;->getPlayProfile()Ljava/lang/String;

    move-result-object v0

    .line 836
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v1

    .line 837
    :goto_0
    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v2, :cond_1

    .line 838
    invoke-virtual {v2}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 840
    :cond_1
    new-instance v2, Lcom/synology/dsvideo/PlayControlHelper$35;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/synology/dsvideo/PlayControlHelper$35;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Ljava/lang/String;Z)V

    iput-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    .line 845
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$36;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$36;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v2, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 851
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$37;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/synology/dsvideo/PlayControlHelper$37;-><init>(Lcom/synology/dsvideo/PlayControlHelper;ZZZ)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 937
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p3, 0x0

    new-array p3, p3, [Ljava/lang/Void;

    invoke-virtual {p1, p2, p3}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private openRawStream()V
    .locals 3

    .line 1029
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 1030
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1032
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$42;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$42;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    .line 1037
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$43;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$43;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 1043
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$44;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$44;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 1068
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private openRemuxStream(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 950
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->openRemuxStream(ZZ)V

    return-void
.end method

.method private openRemuxStream(ZZ)V
    .locals 2

    .line 954
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v0

    .line 955
    :goto_0
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v1, :cond_1

    .line 956
    invoke-virtual {v1}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 958
    :cond_1
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$39;

    invoke-direct {v1, p0, v0, p1}, Lcom/synology/dsvideo/PlayControlHelper$39;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Z)V

    iput-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    .line 963
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$40;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$40;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v1, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 969
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$41;

    invoke-direct {v1, p0, p1, p2}, Lcom/synology/dsvideo/PlayControlHelper$41;-><init>(Lcom/synology/dsvideo/PlayControlHelper;ZZ)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 1025
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {p1, p2, v0}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private openStream()V
    .locals 3

    .line 815
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->canExoPlayerPlayRaw()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isForceOpenThirdPartyPlayer()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 824
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->canTranscode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 825
    invoke-direct {p0, v2, v2, v1}, Lcom/synology/dsvideo/PlayControlHelper;->openHLSStream(ZZZ)V

    goto :goto_1

    .line 829
    :cond_1
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->openRawStream()V

    goto :goto_1

    .line 816
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->needTranscode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 817
    invoke-direct {p0, v2, v2, v1}, Lcom/synology/dsvideo/PlayControlHelper;->openHLSStream(ZZZ)V

    goto :goto_1

    .line 818
    :cond_3
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->selectedTrackNeedRemux()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 819
    invoke-direct {p0, v2}, Lcom/synology/dsvideo/PlayControlHelper;->openRemuxStream(Z)V

    goto :goto_1

    .line 821
    :cond_4
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->openRawStream()V

    :goto_1
    return-void
.end method

.method private resetData()V
    .locals 1

    const/4 v0, 0x0

    .line 230
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsPlaybackSettingReady:Z

    .line 231
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsAudioTrackReady:Z

    .line 232
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsSubtitleReady:Z

    .line 233
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsTrackInfoReady:Z

    const/4 v0, 0x0

    .line 235
    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    .line 236
    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPreviousSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    .line 237
    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedSubtitle:Lcom/synology/dsvideo/model/SubtitleItem;

    .line 238
    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    .line 239
    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitles:Ljava/util/List;

    .line 240
    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoCodecProfile:Ljava/lang/String;

    return-void
.end method

.method private savePlaybackSetting()V
    .locals 3

    .line 1479
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportPlaybackSetting()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1482
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_1

    .line 1483
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1485
    :cond_1
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$63;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$63;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;

    .line 1493
    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private selectAudioTrack(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V
    .locals 1

    .line 624
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPreviousSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    .line 625
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    return-void
.end method

.method private selectDefaultAudioTrack()V
    .locals 7

    .line 597
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-eqz v0, :cond_4

    array-length v1, v0

    if-lez v1, :cond_4

    .line 598
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlaybackSettingVo:Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 599
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->getAudioTrack()Ljava/lang/String;

    move-result-object v0

    .line 600
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .line 601
    invoke-virtual {v5}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 602
    invoke-direct {p0, v5}, Lcom/synology/dsvideo/PlayControlHelper;->selectAudioTrack(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 607
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-nez v0, :cond_3

    .line 608
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    aget-object v0, v0, v2

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->selectAudioTrack(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    goto :goto_1

    .line 611
    :cond_2
    aget-object v0, v0, v2

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->selectAudioTrack(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 613
    :cond_3
    :goto_1
    iput-boolean v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsAudioTrackSelectByUser:Z

    :cond_4
    return-void
.end method

.method private selectFile(Lcom/synology/dsvideo/model/VideoItem$File;Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;Z)V
    .locals 0

    .line 270
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->resetData()V

    .line 271
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    .line 272
    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mGetAudioTrackListener:Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;

    const/4 p1, 0x1

    if-eqz p3, :cond_1

    .line 274
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportPlaybackSetting()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 275
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getPlaybackSettings()V

    goto :goto_0

    .line 277
    :cond_0
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsPlaybackSettingReady:Z

    .line 278
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracksFromDS()V

    .line 279
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getSubtitles()V

    .line 280
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getTrackInfo()V

    goto :goto_0

    .line 284
    :cond_1
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsPlaybackSettingReady:Z

    .line 285
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsAudioTrackReady:Z

    .line 286
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsSubtitleReady:Z

    .line 287
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsTrackInfoReady:Z

    :goto_0
    return-void
.end method

.method private selectLargestFile(Z)V
    .locals 9

    .line 248
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getFiles()[Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v0

    const/4 v1, 0x0

    .line 249
    aget-object v1, v0, v1

    .line 250
    array-length v2, v0

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    .line 251
    :goto_0
    array-length v2, v0

    if-ge v3, v2, :cond_1

    .line 252
    aget-object v2, v0, v3

    .line 254
    :try_start_0
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$File;->getFileSize()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem$File;->getFileSize()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v8, v4, v6

    if-gez v8, :cond_0

    move-object v1, v2

    :catch_0
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 262
    invoke-direct {p0, v1, v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->selectFile(Lcom/synology/dsvideo/model/VideoItem$File;Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;Z)V

    return-void
.end method

.method private setDefaultSubtitle()V
    .locals 4

    const/4 v0, 0x0

    .line 1419
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitle(Lcom/synology/dsvideo/model/SubtitleItem;)V

    .line 1420
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->hasSubtitle()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1421
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlaybackSettingVo:Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1422
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->isShowSubtitle()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1423
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlaybackSettingVo:Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->neverSelectSubtitle()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1424
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/SubtitleItem;

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitle(Lcom/synology/dsvideo/model/SubtitleItem;)V

    goto :goto_1

    .line 1426
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlaybackSettingVo:Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->getSubtitleId()Ljava/lang/String;

    move-result-object v0

    .line 1427
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/SubtitleItem;

    .line 1428
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/SubtitleItem;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1429
    invoke-direct {p0, v2}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitle(Lcom/synology/dsvideo/model/SubtitleItem;)V

    goto :goto_0

    .line 1435
    :cond_2
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/SubtitleItem;

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitle(Lcom/synology/dsvideo/model/SubtitleItem;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private setSelectedSubtitle(Lcom/synology/dsvideo/model/SubtitleItem;)V
    .locals 0

    .line 1469
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedSubtitle:Lcom/synology/dsvideo/model/SubtitleItem;

    .line 1470
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->notifySubtitleChanged()V

    return-void
.end method

.method private showError(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1736
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->showError(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method private showError(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 2

    .line 1740
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1743
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1744
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x104000a

    .line 1745
    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1746
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private updateVideoAndFileWatchRatio(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 5

    .line 1386
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    if-eqz v0, :cond_1

    .line 1387
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getFiles()[Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 1388
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v4}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1389
    iput-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1394
    :cond_1
    :goto_1
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/CacheManager;->updateVideoWatchRatio(Lcom/synology/dsvideo/model/VideoItem;)V

    .line 1395
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "action_update_view"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    return-void
.end method


# virtual methods
.method public cancelSearchSubtitle()V
    .locals 1

    .line 729
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSearchSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 730
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    :cond_0
    return-void
.end method

.method public clearTasks()V
    .locals 1

    .line 1700
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoInfoTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 1701
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1703
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mGetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_1

    .line 1704
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1706
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetPlaybackSettingTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_2

    .line 1707
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1709
    :cond_2
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_3

    .line 1710
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1712
    :cond_3
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTrackTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_4

    .line 1713
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1715
    :cond_4
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mTrackInfoTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_5

    .line 1716
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1718
    :cond_5
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_6

    .line 1719
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1721
    :cond_6
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_7

    .line 1722
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1724
    :cond_7
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_8

    .line 1725
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1727
    :cond_8
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSearchSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_9

    .line 1728
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1730
    :cond_9
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mDownloadSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_a

    .line 1731
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    :cond_a
    return-void
.end method

.method public closeStream()V
    .locals 1

    const/4 v0, 0x0

    .line 1278
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->closeStream(Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V

    return-void
.end method

.method public downloadSubtitle(Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;)V
    .locals 1

    .line 736
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mDownloadSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 737
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 739
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$31;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$31;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mDownloadSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    .line 744
    new-instance p1, Lcom/synology/dsvideo/PlayControlHelper$32;

    invoke-direct {p1, p0, p2}, Lcom/synology/dsvideo/PlayControlHelper$32;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 751
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mDownloadSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$33;

    invoke-direct {v0, p0, p2}, Lcom/synology/dsvideo/PlayControlHelper$33;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;)V

    invoke-virtual {p1, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 758
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mDownloadSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {p1, p2, v0}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public getAudioTracks()[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;
    .locals 1

    .line 557
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    return-object v0
.end method

.method public getPlayPositionMilliSecs()J
    .locals 2

    .line 1245
    iget-wide v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J

    return-wide v0
.end method

.method public getRelatedVideoInitIndex()I
    .locals 1

    .line 358
    iget v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideoInitIndex:I

    return v0
.end method

.method public getRelatedVideos(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
    .locals 6

    const/4 v0, 0x0

    .line 362
    iput v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mRelatedVideoInitIndex:I

    .line 363
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCollectionId:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 364
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->getCollectionVideos(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    return-void

    .line 367
    :cond_0
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, "tv_record"

    const-string v4, "home_video"

    const/4 v5, -0x1

    sparse-switch v2, :sswitch_data_0

    :goto_0
    const/4 v0, -0x1

    goto :goto_1

    :sswitch_0
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    goto :goto_1

    :sswitch_1
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "tvshow_episode"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    goto :goto_1

    :sswitch_3
    const-string v2, "movie"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    :goto_1
    packed-switch v0, :pswitch_data_0

    goto :goto_2

    .line 378
    :pswitch_0
    invoke-direct {p0, v3, p1}, Lcom/synology/dsvideo/PlayControlHelper;->getNearDateVideos(Ljava/lang/String;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    goto :goto_2

    .line 375
    :pswitch_1
    invoke-direct {p0, v4, p1}, Lcom/synology/dsvideo/PlayControlHelper;->getNearDateVideos(Ljava/lang/String;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    goto :goto_2

    .line 372
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->getTVShowEpisodes(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    goto :goto_2

    .line 369
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->getRelatedMovies(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        0x6343f30 -> :sswitch_3
        0x42c34e3b -> :sswitch_2
        0x4a04091b -> :sswitch_1
        0x7a8364ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getSearchSubs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/SubtitleSearchItem;",
            ">;"
        }
    .end annotation

    .line 1460
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSearchSubs:Ljava/util/List;

    return-object v0
.end method

.method public getSelectedAudioTrack()Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    return-object v0
.end method

.method public getSelectedAudioTrackNumForExoPlayer()I
    .locals 6

    .line 340
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    array-length v2, v0

    if-nez v2, :cond_0

    goto :goto_2

    .line 343
    :cond_0
    array-length v0, v0

    new-array v0, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 345
    :goto_0
    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    array-length v5, v4

    if-ge v2, v5, :cond_2

    .line 346
    aget-object v4, v4, v2

    .line 347
    invoke-virtual {v4}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getCodec()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/synology/dsvideo/PlayControlHelper;->needRemux(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 348
    aput v1, v0, v2

    goto :goto_1

    .line 350
    :cond_1
    aput v3, v0, v2

    add-int/lit8 v3, v3, 0x1

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 354
    :cond_2
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedAudioTrackNumber()I

    move-result v1

    aget v0, v0, v1

    return v0

    :cond_3
    :goto_2
    return v1
.end method

.method public getSelectedAudioTrackNumber()I
    .locals 4

    .line 329
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    array-length v0, v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 330
    :goto_0
    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    array-length v3, v2

    if-ge v0, v3, :cond_1

    .line 331
    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public getSelectedFile()Lcom/synology/dsvideo/model/VideoItem$File;
    .locals 1

    .line 321
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    return-object v0
.end method

.method public getSelectedSubtitle()Lcom/synology/dsvideo/model/SubtitleItem;
    .locals 1

    .line 1449
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedSubtitle:Lcom/synology/dsvideo/model/SubtitleItem;

    return-object v0
.end method

.method public getSelectedSubtitleName()Ljava/lang/String;
    .locals 2

    .line 1453
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitle()Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1454
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    const v1, 0x7f1000fd

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1456
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitle()Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/SubtitleItem;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSubtitleItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/SubtitleItem;",
            ">;"
        }
    .end annotation

    .line 1445
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    return-object v0
.end method

.method public getThirdPartySubtitles(Landroid/support/v4/app/Fragment;)V
    .locals 2

    .line 1522
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 1523
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1525
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$64;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$64;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    .line 1530
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$65;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$65;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v4/app/Fragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 1537
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$66;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$66;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v4/app/Fragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 1548
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public getVideoInfo(ZLcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;)V
    .locals 3

    const/4 v0, 0x0

    .line 162
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPending:Z

    .line 163
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v1

    if-eqz p1, :cond_0

    .line 165
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoId:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lcom/synology/dsvideo/CacheManager;->removeVideoItemCache(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    :cond_0
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mInfoLoaded:Z

    .line 168
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoInfoTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz p1, :cond_1

    .line 169
    invoke-virtual {p1}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 171
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoId:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lcom/synology/dsvideo/CacheManager;->getVideoItemCache(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 172
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoId:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Lcom/synology/dsvideo/CacheManager;->getVideoItemCache(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p2, :cond_2

    .line 174
    invoke-interface {p2, p1}, Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;->onGetVideoInfo(Lcom/synology/dsvideo/model/VideoItem;)V

    :cond_2
    const/4 p1, 0x1

    .line 176
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mInfoLoaded:Z

    goto :goto_0

    .line 178
    :cond_3
    new-instance p1, Lcom/synology/dsvideo/PlayControlHelper$1;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/PlayControlHelper$1;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoInfoTask:Lcom/synology/sylib/net/NetworkTask;

    .line 183
    new-instance v2, Lcom/synology/dsvideo/PlayControlHelper$2;

    invoke-direct {v2, p0, v1, p2}, Lcom/synology/dsvideo/PlayControlHelper$2;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/CacheManager;Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;)V

    invoke-virtual {p1, v2}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 195
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoInfoTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance p2, Lcom/synology/dsvideo/PlayControlHelper$3;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/PlayControlHelper$3;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {p1, p2}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 205
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoInfoTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {p1, p2, v0}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method public getVideoItem()Lcom/synology/dsvideo/model/VideoItem;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    return-object v0
.end method

.method public getVideoType()Ljava/lang/String;
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    return-object v0
.end method

.method public hasSubtitle()Z
    .locals 1

    .line 1441
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isInfoLoaded()Z
    .locals 1

    .line 222
    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mInfoLoaded:Z

    return v0
.end method

.method public isVideoWatchToEnd(I)Z
    .locals 6

    .line 1689
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1690
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getDuration()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/synology/dsvideo/Utils;->getSecondsFromHMS(Ljava/lang/String;)I

    move-result v0

    if-ltz p1, :cond_1

    .line 1692
    div-int/lit16 p1, p1, 0x3e8

    int-to-double v2, v0

    const-wide v4, 0x3fee666666666666L    # 0.95

    mul-double v2, v2, v4

    double-to-int v0, v2

    if-le p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public needOpenThirdPartyPlayer(Ljava/lang/String;Z)Z
    .locals 2

    .line 1212
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isForceOpenThirdPartyPlayer()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "raw"

    .line 1215
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    :cond_1
    if-eqz p2, :cond_2

    return v1

    .line 1221
    :cond_2
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getCodec()Ljava/lang/String;

    move-result-object p1

    const-string p2, "dts"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 1222
    :goto_0
    invoke-static {}, Lcom/synology/dsvideo/Utils;->isDtsPassThrough()Z

    move-result p2

    if-nez p2, :cond_4

    if-nez p1, :cond_6

    :cond_4
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->canVideoCodecPlayRaw()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->canExoPlayerPlayRaw()Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    :cond_6
    :goto_1
    return v1
.end method

.method public needSelectAudioTrack()Z
    .locals 2

    .line 629
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mAudioTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-eqz v0, :cond_0

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

# [MOD] 统一所有外部播放器的进度读取，无 position 时不更新服务器
# [MOD] 同时同步存储 fileId + ratio 到 Common 静态字段供即时更新
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 6

    # [MOD] 停止保活服务
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;
    invoke-static {v0}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->stop(Landroid/content/Context;)V

    # [MOD] 重置 sUpdatedRatio，避免旧值影响 Fragment 的"看完"判断
    const/4 v0, 0x0
    sput v0, Lcom/synology/dsvideo/Common;->sUpdatedRatio:F

    # intent 为 null → 返回
    if-nez p3, :cond_intent_ok
    return-void

    :cond_intent_ok
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->closeStream()V

    # mSelectedFile 为 null → 返回
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;
    if-nez p1, :cond_file_ok
    return-void

    :cond_file_ok
    # 预先获取 duration (ms) 用于 ratio 计算
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getDuration()Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Lcom/synology/dsvideo/Utils;->getSecondsFromHMS(Ljava/lang/String;)I
    move-result v4
    int-to-long v4, v4
    const-wide/16 v2, 0x3e8
    mul-long v4, v4, v2

    # 尝试读取 MX Player 的 "position" (int, ms)
    const-string v0, "position"
    invoke-virtual {p3, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_check_vlc

    const/4 v1, 0x0
    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    # position > 0 才更新
    if-lez v0, :cond_done
    int-to-long v0, v0
    invoke-virtual {p0, v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(J)V
    # [MOD] 同步更新内部位置，防止 onPlayFromMediaId 用旧值覆盖
    iput-wide v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J
    goto :goto_done

    :cond_check_vlc
    # 尝试读取 VLC 的 "extra_position" (long, ms)
    const-string v0, "extra_position"
    const-wide/16 v2, -0x1
    invoke-virtual {p3, v0, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J
    move-result-wide v0
    # extra_position > 0 才更新
    const-wide/16 v2, 0x0
    cmp-long p1, v0, v2
    if-lez p1, :cond_check_completion
    invoke-virtual {p0, v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(J)V
    # [MOD] 同步更新内部位置
    iput-wide v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J
    goto :goto_done

    :cond_check_completion
    # [MOD] 没有 position 也没有 extra_position → 检查 MX Player 的 end_by=playback_completion
    const-string v0, "end_by"
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "playback_completion"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_done

    # 自然播放完成：用全时长标记为看完
    invoke-virtual {p0, v4, v5}, Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(J)V
    # [MOD] 同步更新内部位置
    iput-wide v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J

    :cond_done
    :goto_done
    # [MOD] 正常路径：清除 SP 中的播放上下文（不再需要恢复）
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;
    if-eqz v0, :cond_skip_clear_ctx
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "pending_ext_file_id"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v1, "pending_ext_duration_ms"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v1, "recovery_position_ms"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :cond_skip_clear_ctx
    return-void
.end method

# [MOD] 将播放位置同步存储到 Common 静态字段
# p1-p2: position (long, ms), p3-p4: durationMs (long)
.method private storeProgressToCommon(JJ)V
    .locals 3

    # 获取 fileId
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/synology/dsvideo/Common;->sUpdatedFileId:Ljava/lang/String;

    # 计算 ratio = position / durationMs
    const-wide/16 v0, 0x0
    cmp-long v2, p3, v0
    if-lez v2, :cond_no_ratio

    long-to-float v0, p1
    long-to-float v1, p3
    div-float/2addr v0, v1
    const/high16 v1, 0x3f800000    # 1.0f
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F
    move-result v0
    sput v0, Lcom/synology/dsvideo/Common;->sUpdatedRatio:F
    goto :goto_set_flag

    :cond_no_ratio
    const/4 v0, 0x0
    sput v0, Lcom/synology/dsvideo/Common;->sUpdatedRatio:F

    :goto_set_flag
    const/4 v0, 0x1
    sput-boolean v0, Lcom/synology/dsvideo/Common;->sPendingWatchUpdate:Z
    return-void
.end method

.method public openPlayerPage()V
    .locals 1

    .line 1497
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->readyToPlay()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1498
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPending:Z

    .line 1499
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->openExoPlayer()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1501
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPending:Z

    :goto_0
    return-void
.end method

.method public openThirdPartyPlayer(Landroid/support/v4/app/Fragment;)V
    .locals 7

    .line 1552
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1555
    :cond_0

    # [MOD] 保存播放上下文到 SharedPreferences（进程死亡恢复用）
    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;
    if-eqz v3, :cond_skip_save_ctx

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;
    move-result-object v4

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/VideoItem$File;->getDuration()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Lcom/synology/dsvideo/Utils;->getSecondsFromHMS(Ljava/lang/String;)I
    move-result v3
    mul-int/lit16 v3, v3, 0x3e8
    int-to-long v5, v3

    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;
    invoke-static {v3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v3
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    const-string v0, "pending_ext_file_id"
    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v0, "pending_ext_duration_ms"
    invoke-interface {v3, v0, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_skip_save_ctx

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mStreamInfoVo:Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/StreamInfoVo;->getStreamId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mStreamInfoVo:Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/StreamInfoVo;->getFormat()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getStreamUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1556
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1557
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "video/*"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    # [MOD] 传递视频标题给外部播放器（MX/VLC/nPlayer/mpv 等都识别 "title" extra）
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;
    if-eqz v0, :cond_skip_title
    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->buildExternalPlayerTitle(Lcom/synology/dsvideo/model/VideoItem;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_skip_title
    const-string v2, "title"
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    :cond_skip_title

    const-string v0, "org.videolan.vlc"

    .line 1560
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1561
    invoke-static {}, Lcom/synology/dsvideo/Utils;->isSwissComm()Z

    move-result v2

    const-string v3, "position"

    if-eqz v2, :cond_1

    invoke-static {v1}, Lcom/synology/dsvideo/Utils;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1562
    iget-wide v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J

    long-to-int v2, v4

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1563
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "org.videolan.vlc.gui.video.VideoPlayerActivity"

    invoke-direct {v2, v0, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 1564
    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->skipClearPinCodeOnce()V

    # [MOD] 启动保活服务
    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;
    invoke-static {v3}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->start(Landroid/content/Context;)V

    const/16 v0, 0x54f

    .line 1565
    invoke-virtual {p1, v1, v0}, Landroid/support/v4/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 1570
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper;->hasSubtitle()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1571
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 1572
    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-array v4, v2, [Landroid/net/Uri;

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_2

    .line 1574
    iget-object v6, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/synology/dsvideo/model/SubtitleItem;

    invoke-virtual {v6}, Lcom/synology/dsvideo/model/SubtitleItem;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v5

    .line 1575
    iget-object v6, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSubtitleItems:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/synology/dsvideo/model/SubtitleItem;

    invoke-virtual {v6}, Lcom/synology/dsvideo/model/SubtitleItem;->getUri()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    const-string v2, "subs.name"

    .line 1577
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "subs"

    .line 1578
    invoke-virtual {v1, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1581
    :cond_3
    iget-wide v4, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J

    long-to-int v0, v4

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "return_result"

    const/4 v2, 0x1

    .line 1583
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    # [MOD] 检查用户选择的外部播放器偏好
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getExternalPlayer()Ljava/lang/String;
    move-result-object v0
    const-string v2, "auto"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :cond_mod_auto_detect

    # 非 auto：映射偏好值到包名
    const-string v2, "mx_pro"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_mod_p1
    const-string v0, "com.mxtech.videoplayer.pro"
    goto :cond_mod_set_pkg

    :cond_mod_p1
    const-string v2, "mx_free"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_mod_p2
    const-string v0, "com.mxtech.videoplayer.ad"
    goto :cond_mod_set_pkg

    :cond_mod_p2
    const-string v2, "vlc"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_mod_p3
    const-string v0, "org.videolan.vlc"
    goto :cond_mod_set_pkg

    :cond_mod_p3
    const-string v2, "nplayer"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_mod_p4
    const-string v0, "com.newin.nplayer.pro"
    goto :cond_mod_set_pkg

    :cond_mod_p4
    const-string v2, "mpv"
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_mod_p5
    const-string v0, "is.xyz.mpv"
    goto :cond_mod_set_pkg

    :cond_mod_p5
    # system_default 或未知值：不设包名
    const/4 v0, 0x0

    :cond_mod_set_pkg
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    # 非 null 包时检查是否已安装，未安装则回退到自动检测
    if-eqz v0, :cond_mod_do_launch
    invoke-static {v1}, Lcom/synology/dsvideo/Utils;->isIntentAvailable(Landroid/content/Intent;)Z
    move-result v0
    if-nez v0, :cond_mod_do_launch
    goto :cond_mod_auto_detect

    :cond_mod_do_launch
    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->skipClearPinCodeOnce()V
    # [MOD] 启动保活服务
    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;
    invoke-static {v3}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->start(Landroid/content/Context;)V
    const/16 v0, 0x54d
    invoke-virtual {p1, v1, v0}, Landroid/support/v4/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V
    return-void

    :cond_mod_auto_detect
    # 回退到原始的自动检测逻辑

    const-string v0, "com.mxtech.videoplayer.pro"

    .line 1586
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1587
    invoke-static {v1}, Lcom/synology/dsvideo/Utils;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v0

    const/16 v2, 0x54d

    if-eqz v0, :cond_4

    .line 1588
    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->skipClearPinCodeOnce()V

    # [MOD] 启动保活服务
    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;
    invoke-static {v3}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->start(Landroid/content/Context;)V

    .line 1589
    invoke-virtual {p1, v1, v2}, Landroid/support/v4/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_4
    const-string v0, "com.mxtech.videoplayer.ad"

    .line 1593
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1594
    invoke-static {v1}, Lcom/synology/dsvideo/Utils;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1595
    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->skipClearPinCodeOnce()V

    # [MOD] 启动保活服务
    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;
    invoke-static {v3}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->start(Landroid/content/Context;)V

    .line 1596
    invoke-virtual {p1, v1, v2}, Landroid/support/v4/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 1600
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1601
    invoke-static {v1}, Lcom/synology/dsvideo/Utils;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1602
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->showMXPlayerInstallHint()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/synology/dsvideo/Utils;->isSwissComm()Z

    move-result v0

    if-nez v0, :cond_6

    .line 1603
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f100118

    .line 1604
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/synology/dsvideo/PlayControlHelper$69;

    invoke-direct {v2, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$69;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v4/app/Fragment;)V

    const v3, 0x7f1000aa

    .line 1605
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/synology/dsvideo/PlayControlHelper$68;

    invoke-direct {v2, p0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper$68;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v4/app/Fragment;Landroid/content/Intent;)V

    const v3, 0x7f10010c

    .line 1618
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/synology/dsvideo/PlayControlHelper$67;

    invoke-direct {v2, p0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper$67;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v4/app/Fragment;Landroid/content/Intent;)V

    const p1, 0x7f100037

    .line 1624
    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1629
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 1630
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$70;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$70;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1635
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_1

    :cond_6
    # [MOD] 启动保活服务
    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;
    invoke-static {v3}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->start(Landroid/content/Context;)V
    const/16 v0, 0x54e

    .line 1637
    invoke-virtual {p1, v1, v0}, Landroid/support/v4/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_1
    return-void

    .line 1641
    :cond_7
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10007c

    .line 1642
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$71;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$71;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v4/app/Fragment;)V

    const p1, 0x7f100102

    .line 1643
    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1649
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public reOpenRemuxStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V
    .locals 0

    .line 941
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    .line 942
    new-instance p1, Lcom/synology/dsvideo/PlayControlHelper$38;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/PlayControlHelper$38;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->closeStream(Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V

    return-void
.end method

.method public reOpenStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V
    .locals 0

    .line 806
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    .line 807
    new-instance p1, Lcom/synology/dsvideo/PlayControlHelper$34;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/PlayControlHelper$34;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->closeStream(Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V

    return-void
.end method

.method public readyToPlay()Z
    .locals 1

    .line 1236
    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsAudioTrackReady:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsSubtitleReady:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsTrackInfoReady:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsPlaybackSettingReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public resumePlayBackThenOpenStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V
    .locals 2

    .line 1226
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    const-wide/16 v0, 0x0

    .line 1227
    iput-wide v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J

    .line 1228
    new-instance p1, Lcom/synology/dsvideo/PlayControlHelper$50;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/PlayControlHelper$50;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->closeStream(Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V

    return-void
.end method

.method public searchSubtitle(Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;)V
    .locals 2

    .line 696
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSearchSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 697
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 699
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$28;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$28;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSearchSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    .line 704
    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$29;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$29;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 718
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSearchSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$30;

    invoke-direct {v1, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$30;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 725
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSearchSubtitleTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public selectAudioTrackAndSavePlayback(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V
    .locals 1

    const/4 v0, 0x1

    .line 618
    iput-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mIsAudioTrackSelectByUser:Z

    .line 619
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->selectAudioTrack(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 620
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->savePlaybackSetting()V

    return-void
.end method

.method public selectFile(Lcom/synology/dsvideo/model/VideoItem$File;Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;)V
    .locals 1

    const/4 v0, 0x1

    .line 266
    invoke-direct {p0, p1, p2, v0}, Lcom/synology/dsvideo/PlayControlHelper;->selectFile(Lcom/synology/dsvideo/model/VideoItem$File;Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;Z)V

    return-void
.end method

.method public selectLargestFile()V
    .locals 1

    const/4 v0, 0x1

    .line 244
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->selectLargestFile(Z)V

    return-void
.end method

.method public selectedTrackNeedRemux()Z
    .locals 2

    .line 1159
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedAudioTrack:Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-eqz v0, :cond_1

    .line 1160
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getCodec()Ljava/lang/String;

    move-result-object v0

    .line 1161
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isForceOpenThirdPartyPlayer()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1162
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->needRemuxForThirdPartyPlayer(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 1164
    :cond_0
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayControlHelper;->needRemux(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public setBindFragment(Landroid/support/v4/app/Fragment;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mFragment:Landroid/support/v4/app/Fragment;

    .line 158
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mContext:Landroid/content/Context;

    return-void
.end method

.method public setIsWatched(Z)V
    .locals 2

    .line 1353
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 1354
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1356
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$60;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$60;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Z)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    .line 1362
    new-instance p1, Lcom/synology/dsvideo/PlayControlHelper$61;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/PlayControlHelper$61;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 1371
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$62;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$62;-><init>(Lcom/synology/dsvideo/PlayControlHelper;)V

    invoke-virtual {p1, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 1381
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public setSelectedSubtitleAndSavePlayback(Lcom/synology/dsvideo/model/SubtitleItem;)V
    .locals 0

    .line 1464
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitle(Lcom/synology/dsvideo/model/SubtitleItem;)V

    .line 1465
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayControlHelper;->savePlaybackSetting()V

    return-void
.end method

.method public setVideoItem(Lcom/synology/dsvideo/model/VideoItem;Z)V
    .locals 1

    .line 210
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    .line 211
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoId:Ljava/lang/String;

    .line 212
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mVideoType:Ljava/lang/String;

    const/4 p1, 0x1

    .line 213
    iput-boolean p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mInfoLoaded:Z

    .line 214
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/PlayControlHelper;->selectLargestFile(Z)V

    return-void
.end method

.method public setWatchPosition(J)V
    .locals 0

    .line 1241
    iput-wide p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mPlayPositionMilliSecs:J

    return-void
.end method

.method public setWatchStatus(J)V
    .locals 4

    # [MOD] 存储进度到 Common 静态字段供即时更新（覆盖内置播放器 + 外部播放器所有路径）
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;
    if-eqz v0, :cond_skip_store

    # 存储 fileId
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;
    move-result-object v1
    sput-object v1, Lcom/synology/dsvideo/Common;->sUpdatedFileId:Ljava/lang/String;

    # 计算 ratio = position(ms) / duration(ms)
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getDuration()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lcom/synology/dsvideo/Utils;->getSecondsFromHMS(Ljava/lang/String;)I
    move-result v0
    if-lez v0, :cond_skip_store

    int-to-long v0, v0
    const-wide/16 v2, 0x3e8
    mul-long/2addr v0, v2
    # v0:v1 = durationMs, p1:p2 = positionMs
    long-to-float v2, p1
    long-to-float v3, v0
    div-float/2addr v2, v3
    const/high16 v3, 0x3f800000    # 1.0f
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F
    move-result v2
    sput v2, Lcom/synology/dsvideo/Common;->sUpdatedRatio:F

    const/4 v0, 0x1
    sput-boolean v0, Lcom/synology/dsvideo/Common;->sPendingWatchUpdate:Z

    :cond_skip_store
    const/4 v0, 0x0

    .line 1317
    invoke-virtual {p0, p1, p2, v0}, Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(JLcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V

    return-void
.end method

.method public setWatchStatus(JLcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V
    .locals 1

    .line 1321
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 1322
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 1324
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$57;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/dsvideo/PlayControlHelper$57;-><init>(Lcom/synology/dsvideo/PlayControlHelper;J)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    .line 1330
    new-instance p1, Lcom/synology/dsvideo/PlayControlHelper$58;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/PlayControlHelper$58;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 1342
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance p2, Lcom/synology/dsvideo/PlayControlHelper$59;

    invoke-direct {p2, p0, p3}, Lcom/synology/dsvideo/PlayControlHelper$59;-><init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V

    invoke-virtual {p1, p2}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 1349
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper;->mSetWatchStatusTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p3, 0x0

    new-array p3, p3, [Ljava/lang/Void;

    invoke-virtual {p1, p2, p3}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

# [MOD] 构建外部播放器标题：电影 → "Title"，剧集 → "ShowName-S01E03-EpisodeTitle"
.method private static buildExternalPlayerTitle(Lcom/synology/dsvideo/model/VideoItem;)Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getTitle()Ljava/lang/String;
    move-result-object v0

    if-nez v0, :cond_title_ok
    const/4 v0, 0x0
    return-object v0

    :cond_title_ok
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;
    move-result-object v1
    const-string v2, "tvshow_episode"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_return_title

    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getSeason()I
    move-result v2
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getEpisode()I
    move-result v3

    if-nez v2, :cond_has_se
    if-eqz v3, :cond_tagline

    :cond_has_se
    const-string v0, "-"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_skip_season
    const-string v0, "S"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/16 v0, 0xa
    if-ge v2, v0, :cond_season_no_pad
    const-string v0, "0"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :cond_season_no_pad
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :cond_skip_season

    if-eqz v3, :cond_tagline
    const-string v0, "E"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/16 v0, 0xa
    if-ge v3, v0, :cond_ep_no_pad
    const-string v0, "0"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :cond_ep_no_pad
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_tagline
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getTagline()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_build
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v2
    if-lez v2, :cond_build
    const-string v2, "-"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_build
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0

    :cond_return_title
    return-object v0
.end method
