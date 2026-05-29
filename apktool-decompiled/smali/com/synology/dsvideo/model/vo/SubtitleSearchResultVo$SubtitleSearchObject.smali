.class public Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;
.super Ljava/lang/Object;
.source "SubtitleSearchResultVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubtitleSearchObject"
.end annotation


# instance fields
.field private downloaded:Z

.field private filename:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private language:Ljava/lang/String;

.field private language_id:Ljava/lang/String;

.field private plugin_id:Ljava/lang/String;

.field private plugin_title:Ljava/lang/String;

.field private subtitle_id:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDisplayName()Ljava/lang/String;
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->plugin_title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->language_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->filename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDownloadId()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->filename:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguageId()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->language_id:Ljava/lang/String;

    return-object v0
.end method

.method public getPluginId()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->plugin_id:Ljava/lang/String;

    return-object v0
.end method

.method public getpluginTitle()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->plugin_title:Ljava/lang/String;

    return-object v0
.end method

.method public isDownloaded()Z
    .locals 1

    .line 31
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->downloaded:Z

    return v0
.end method

.method public setDownloaded(Z)V
    .locals 0

    .line 51
    iput-boolean p1, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->downloaded:Z

    return-void
.end method
