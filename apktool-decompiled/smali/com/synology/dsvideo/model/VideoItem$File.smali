.class public Lcom/synology/dsvideo/model/VideoItem$File;
.super Ljava/lang/Object;
.source "VideoItem.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/VideoItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "File"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/dsvideo/model/VideoItem$File;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/synology/dsvideo/model/VideoItem$File;",
            ">;"
        }
    .end annotation
.end field

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private audio_bitrate:J

.field private audio_codec:Ljava/lang/String;

.field private channel:I

.field private container_type:Ljava/lang/String;

.field private conversion_produced:Z

.field private display_x:Ljava/lang/String;

.field private display_y:Ljava/lang/String;

.field private duration:Ljava/lang/String;

.field private filesize:Ljava/lang/String;

.field private frame_bitrate:J

.field private id:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private position:I

.field private resolutionx:Ljava/lang/String;

.field private resolutiony:Ljava/lang/String;

.field private sharepath:Ljava/lang/String;

.field private video_bitrate:J

.field private video_codec:Ljava/lang/String;

.field private watched_ratio:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 437
    new-instance v0, Lcom/synology/dsvideo/model/VideoItem$File$1;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/VideoItem$File$1;-><init>()V

    sput-object v0, Lcom/synology/dsvideo/model/VideoItem$File;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 450
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 454
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 455
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->audio_bitrate:J

    .line 456
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->audio_codec:Ljava/lang/String;

    .line 457
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->channel:I

    .line 458
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->container_type:Ljava/lang/String;

    .line 459
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->duration:Ljava/lang/String;

    .line 460
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->filesize:Ljava/lang/String;

    .line 461
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->frame_bitrate:J

    .line 462
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->id:Ljava/lang/String;

    .line 463
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->path:Ljava/lang/String;

    .line 464
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->display_x:Ljava/lang/String;

    .line 465
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->display_y:Ljava/lang/String;

    .line 466
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->resolutionx:Ljava/lang/String;

    .line 467
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->resolutiony:Ljava/lang/String;

    .line 468
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->sharepath:Ljava/lang/String;

    .line 469
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->video_bitrate:J

    .line 470
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->video_codec:Ljava/lang/String;

    .line 471
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->conversion_produced:Z

    .line 472
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->position:I

    .line 473
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/model/VideoItem$File;->watched_ratio:F

    return-void
.end method

.method public static createFromVideoVo(Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;)Lcom/synology/dsvideo/model/VideoItem$File;
    .locals 3

    .line 411
    new-instance v0, Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/VideoItem$File;-><init>()V

    .line 412
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getAudioBitRate()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->audio_bitrate:J

    .line 413
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getAudioCodec()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->audio_codec:Ljava/lang/String;

    .line 414
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getChannel()I

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->channel:I

    .line 415
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getContainerType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->container_type:Ljava/lang/String;

    .line 416
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getDuration()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->duration:Ljava/lang/String;

    .line 417
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getFilesize()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->filesize:Ljava/lang/String;

    .line 418
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getFrameBitrate()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->frame_bitrate:J

    .line 419
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->id:Ljava/lang/String;

    .line 420
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->path:Ljava/lang/String;

    .line 421
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getDisplayX()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->display_x:Ljava/lang/String;

    .line 422
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getDisplayY()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->display_y:Ljava/lang/String;

    .line 423
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getResolutionx()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->resolutionx:Ljava/lang/String;

    .line 424
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getResolutiony()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->resolutiony:Ljava/lang/String;

    .line 425
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getSharepath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->sharepath:Ljava/lang/String;

    .line 426
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getVideoBitrate()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->video_bitrate:J

    .line 427
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getVideoCodec()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->video_codec:Ljava/lang/String;

    .line 428
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->isConvertFile()Z

    move-result v1

    iput-boolean v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->conversion_produced:Z

    .line 429
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getPosition()I

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/VideoItem$File;->position:I

    .line 430
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getWatchedRatio()F

    move-result p0

    iput p0, v0, Lcom/synology/dsvideo/model/VideoItem$File;->watched_ratio:F

    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/synology/dsvideo/model/VideoItem$File;)I
    .locals 1

    .line 606
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem$File;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 387
    check-cast p1, Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/VideoItem$File;->compareTo(Lcom/synology/dsvideo/model/VideoItem$File;)I

    move-result p1

    return p1
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAudioBitRate()J
    .locals 2

    .line 482
    iget-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->audio_bitrate:J

    return-wide v0
.end method

.method public getAudioCodec()Ljava/lang/String;
    .locals 1

    .line 486
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->audio_codec:Ljava/lang/String;

    return-object v0
.end method

.method public getChannel()I
    .locals 1

    .line 490
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->channel:I

    return v0
.end method

.method public getContainerType()Ljava/lang/String;
    .locals 1

    .line 494
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->container_type:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayX()Ljava/lang/String;
    .locals 1

    .line 533
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->display_x:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayY()Ljava/lang/String;
    .locals 1

    .line 537
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->display_y:Ljava/lang/String;

    return-object v0
.end method

.method public getDuration()Ljava/lang/String;
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->duration:Ljava/lang/String;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 3

    .line 526
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->path:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "/"

    .line 527
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->path:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getFileSize()Ljava/lang/String;
    .locals 1

    .line 502
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->filesize:Ljava/lang/String;

    return-object v0
.end method

.method public getFrameBitrate()J
    .locals 2

    .line 506
    iget-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->frame_bitrate:J

    return-wide v0
.end method

.method public getHumanReadableFrameBitrate()Ljava/lang/String;
    .locals 5

    .line 510
    iget-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->frame_bitrate:J

    const-wide/16 v2, 0x400

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 511
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/synology/dsvideo/model/VideoItem$File;->frame_bitrate:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "Kbps"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    long-to-float v0, v0

    const/high16 v1, 0x44800000    # 1024.0f

    div-float/2addr v0, v1

    .line 514
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v2, v3

    const-string v0, "%.1f Kbps"

    invoke-static {v1, v0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 518
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 522
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()I
    .locals 1

    .line 573
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->position:I

    return v0
.end method

.method public getResolutionX()Ljava/lang/String;
    .locals 1

    .line 541
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->resolutionx:Ljava/lang/String;

    return-object v0
.end method

.method public getResolutionY()Ljava/lang/String;
    .locals 1

    .line 545
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->resolutiony:Ljava/lang/String;

    return-object v0
.end method

.method public getSharepath()Ljava/lang/String;
    .locals 1

    .line 549
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->sharepath:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoBitrate()J
    .locals 2

    .line 553
    iget-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->video_bitrate:J

    return-wide v0
.end method

.method public getVideoCodec()Ljava/lang/String;
    .locals 1

    .line 557
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->video_codec:Ljava/lang/String;

    return-object v0
.end method

.method public getWatchedRatio()F
    .locals 1

    .line 565
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->watched_ratio:F

    return v0
.end method

.method public isConvertFile()Z
    .locals 1

    .line 478
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->conversion_produced:Z

    return v0
.end method

.method public setPosition(I)V
    .locals 0

    .line 569
    iput p1, p0, Lcom/synology/dsvideo/model/VideoItem$File;->position:I

    return-void
.end method

.method public setWatchedRatio(F)V
    .locals 0

    .line 561
    iput p1, p0, Lcom/synology/dsvideo/model/VideoItem$File;->watched_ratio:F

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 583
    iget-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->audio_bitrate:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 584
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->audio_codec:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 585
    iget p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->channel:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 586
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->container_type:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 587
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->duration:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 588
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->filesize:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 589
    iget-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->frame_bitrate:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 590
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 591
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 592
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->display_x:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 593
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->display_y:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 594
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->resolutionx:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 595
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->resolutiony:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 596
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->sharepath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 597
    iget-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem$File;->video_bitrate:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 598
    iget-object p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->video_codec:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 599
    iget-boolean p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->conversion_produced:Z

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 600
    iget p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->position:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 601
    iget p2, p0, Lcom/synology/dsvideo/model/VideoItem$File;->watched_ratio:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method
