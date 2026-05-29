.class public Lcom/synology/dsvideo/model/SubtitleSearchItem;
.super Lcom/synology/dsvideo/model/SubtitleItem;
.source "SubtitleSearchItem.java"


# instance fields
.field private subtitleSearchObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

.field private subtitleV2Vo:Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;)V
    .locals 1

    const/4 v0, 0x0

    .line 13
    invoke-direct {p0, v0, v0, v0}, Lcom/synology/dsvideo/model/SubtitleItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    iput-object p1, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleSearchObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleV2Vo:Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleSearchObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->getDownloadId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleSearchObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSubtitleSearchObject()Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleSearchObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    return-object v0
.end method

.method public getSubtitleV2Vo()Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleV2Vo:Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;

    return-object v0
.end method

.method public isDownloaded()Z
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleSearchObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->isDownloaded()Z

    move-result v0

    return v0
.end method

.method public setIsDownloaded(Z)V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleSearchObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->setDownloaded(Z)V

    return-void
.end method

.method public setSubtitleV2Vo(Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;)V
    .locals 3

    .line 34
    iput-object p1, p0, Lcom/synology/dsvideo/model/SubtitleSearchItem;->subtitleV2Vo:Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;

    .line 35
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedFile()Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getId()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getSubtitleUrlV2(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 36
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/SubtitleSearchItem;->setUri(Ljava/lang/String;)V

    return-void
.end method
