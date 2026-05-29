.class public Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;
.super Ljava/lang/Object;
.source "SubtitleSearchResultVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;
    }
.end annotation


# instance fields
.field private subtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSubtitles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;",
            ">;"
        }
    .end annotation

    .line 9
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;->subtitles:Ljava/util/List;

    return-object v0
.end method
