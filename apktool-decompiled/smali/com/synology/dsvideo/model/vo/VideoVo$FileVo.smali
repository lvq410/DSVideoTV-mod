.class public Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;
.super Ljava/lang/Object;
.source "VideoVo.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/VideoVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileVo"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;",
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

    .line 113
    new-instance v0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo$1;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo$1;-><init>()V

    sput-object v0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 225
    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->conversion_produced:Z

    .line 127
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->audio_bitrate:J

    .line 128
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->audio_codec:Ljava/lang/String;

    .line 129
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->channel:I

    .line 130
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->container_type:Ljava/lang/String;

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->duration:Ljava/lang/String;

    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->filesize:Ljava/lang/String;

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->frame_bitrate:J

    .line 134
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->id:Ljava/lang/String;

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->path:Ljava/lang/String;

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->resolutionx:Ljava/lang/String;

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->resolutiony:Ljava/lang/String;

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->sharepath:Ljava/lang/String;

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->video_bitrate:J

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->video_codec:Ljava/lang/String;

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->conversion_produced:Z

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->position:I

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->watched_ratio:F

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;)I
    .locals 1

    .line 269
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 106
    check-cast p1, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->compareTo(Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;)I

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

    .line 148
    iget-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->audio_bitrate:J

    return-wide v0
.end method

.method public getAudioCodec()Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->audio_codec:Ljava/lang/String;

    return-object v0
.end method

.method public getChannel()I
    .locals 1

    .line 158
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->channel:I

    return v0
.end method

.method public getContainerType()Ljava/lang/String;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->container_type:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayX()Ljava/lang/String;
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->display_x:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayY()Ljava/lang/String;
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->display_y:Ljava/lang/String;

    return-object v0
.end method

.method public getDuration()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->duration:Ljava/lang/String;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 3

    .line 191
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->path:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "/"

    .line 192
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->path:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getFilesize()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->filesize:Ljava/lang/String;

    return-object v0
.end method

.method public getFrameBitrate()J
    .locals 2

    .line 179
    iget-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->frame_bitrate:J

    return-wide v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()I
    .locals 1

    .line 233
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->position:I

    return v0
.end method

.method public getResolutionx()Ljava/lang/String;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->resolutionx:Ljava/lang/String;

    return-object v0
.end method

.method public getResolutiony()Ljava/lang/String;
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->resolutiony:Ljava/lang/String;

    return-object v0
.end method

.method public getSharepath()Ljava/lang/String;
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->sharepath:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoBitrate()J
    .locals 2

    .line 217
    iget-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->video_bitrate:J

    return-wide v0
.end method

.method public getVideoCodec()Ljava/lang/String;
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->video_codec:Ljava/lang/String;

    return-object v0
.end method

.method public getWatchedRatio()F
    .locals 1

    .line 238
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->watched_ratio:F

    return v0
.end method

.method public isConvertFile()Z
    .locals 1

    .line 228
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->conversion_produced:Z

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 248
    iget-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->audio_bitrate:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 249
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->audio_codec:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 250
    iget p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->channel:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 251
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->container_type:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 252
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->duration:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 253
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->filesize:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 254
    iget-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->frame_bitrate:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 255
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 256
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 257
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->resolutionx:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 258
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->resolutiony:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 259
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->sharepath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 260
    iget-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->video_bitrate:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 261
    iget-object p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->video_codec:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 262
    iget-boolean p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->conversion_produced:Z

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 263
    iget p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->position:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 264
    iget p2, p0, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->watched_ratio:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method
