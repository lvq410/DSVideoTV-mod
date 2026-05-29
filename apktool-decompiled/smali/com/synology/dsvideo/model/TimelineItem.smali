.class public Lcom/synology/dsvideo/model/TimelineItem;
.super Ljava/lang/Object;
.source "TimelineItem.java"


# instance fields
.field endDate:Ljava/lang/String;

.field ids:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field startDate:Ljava/lang/String;

.field videos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/synology/dsvideo/model/TimelineItem;->startDate:Ljava/lang/String;

    .line 14
    iput-object p1, p0, Lcom/synology/dsvideo/model/TimelineItem;->endDate:Ljava/lang/String;

    .line 15
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/synology/dsvideo/model/TimelineItem;->ids:Ljava/util/List;

    .line 16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/synology/dsvideo/model/TimelineItem;->videos:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addIds(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->ids:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public addVideo(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->videos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getEndDate()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->endDate:Ljava/lang/String;

    return-object v0
.end method

.method public getGroupSize()I
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->ids:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getGroupTitle()Ljava/lang/String;
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->startDate:Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/dsvideo/model/TimelineItem;->endDate:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->startDate:Ljava/lang/String;

    return-object v0

    .line 55
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/dsvideo/model/TimelineItem;->startDate:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/synology/dsvideo/model/TimelineItem;->endDate:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->ids:Ljava/util/List;

    return-object v0
.end method

.method public getStartDate()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->startDate:Ljava/lang/String;

    return-object v0
.end method

.method public getVideos()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/synology/dsvideo/model/TimelineItem;->videos:Ljava/util/List;

    return-object v0
.end method

.method public setStartDate(Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/synology/dsvideo/model/TimelineItem;->startDate:Ljava/lang/String;

    return-void
.end method
