.class public Lcom/synology/dsvideo/model/Video$VideoBuilder;
.super Ljava/lang/Object;
.source "Video.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/Video;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoBuilder"
.end annotation


# instance fields
.field private bgImageUrl:Ljava/lang/String;

.field private cardImageUrl:Ljava/lang/String;

.field private category:Ljava/lang/String;

.field private desc:Ljava/lang/String;

.field private id:J

.field private studio:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private videoUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bgImageUrl(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;
    .locals 0

    .line 150
    iput-object p1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->bgImageUrl:Ljava/lang/String;

    return-object p0
.end method

.method public build()Lcom/synology/dsvideo/model/Video;
    .locals 12

    .line 178
    new-instance v11, Lcom/synology/dsvideo/model/Video;

    iget-wide v1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->id:J

    iget-object v3, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->category:Ljava/lang/String;

    iget-object v4, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->title:Ljava/lang/String;

    iget-object v5, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->desc:Ljava/lang/String;

    iget-object v6, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->videoUrl:Ljava/lang/String;

    iget-object v7, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->bgImageUrl:Ljava/lang/String;

    iget-object v8, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->cardImageUrl:Ljava/lang/String;

    iget-object v9, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->studio:Ljava/lang/String;

    const/4 v10, 0x0

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lcom/synology/dsvideo/model/Video;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/synology/dsvideo/model/Video$1;)V

    return-object v11
.end method

.method public buildFromMediaDesc(Landroid/media/MediaDescription;)Lcom/synology/dsvideo/model/Video;
    .locals 12

    .line 165
    new-instance v11, Lcom/synology/dsvideo/model/Video;

    .line 166
    invoke-virtual {p1}, Landroid/media/MediaDescription;->getMediaId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v3, ""

    .line 168
    invoke-virtual {p1}, Landroid/media/MediaDescription;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 169
    invoke-virtual {p1}, Landroid/media/MediaDescription;->getDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const-string v7, ""

    .line 172
    invoke-virtual {p1}, Landroid/media/MediaDescription;->getIconUri()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 173
    invoke-virtual {p1}, Landroid/media/MediaDescription;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lcom/synology/dsvideo/model/Video;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/synology/dsvideo/model/Video$1;)V

    return-object v11
.end method

.method public cardImageUrl(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->cardImageUrl:Ljava/lang/String;

    return-object p0
.end method

.method public category(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->category:Ljava/lang/String;

    return-object p0
.end method

.method public description(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->desc:Ljava/lang/String;

    return-object p0
.end method

.method public id(J)Lcom/synology/dsvideo/model/Video$VideoBuilder;
    .locals 0

    .line 125
    iput-wide p1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->id:J

    return-object p0
.end method

.method public studio(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->studio:Ljava/lang/String;

    return-object p0
.end method

.method public title(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->title:Ljava/lang/String;

    return-object p0
.end method

.method public videoUrl(Ljava/lang/String;)Lcom/synology/dsvideo/model/Video$VideoBuilder;
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/synology/dsvideo/model/Video$VideoBuilder;->videoUrl:Ljava/lang/String;

    return-object p0
.end method
