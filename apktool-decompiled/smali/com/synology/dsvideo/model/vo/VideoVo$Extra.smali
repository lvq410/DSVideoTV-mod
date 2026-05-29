.class public Lcom/synology/dsvideo/model/vo/VideoVo$Extra;
.super Ljava/lang/Object;
.source "VideoVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/VideoVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Extra"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;
    }
.end annotation


# instance fields
.field private synoVideoDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "com.synology.Synovideodb"
    .end annotation
.end field

.field private theMovieDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "com.synology.TheMovieDb"
    .end annotation
.end field

.field private theTVDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "com.synology.TheTVDB"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAtMovieId()Ljava/lang/String;
    .locals 2

    .line 284
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->synoVideoDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;

    if-eqz v0, :cond_0

    .line 285
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->getReference()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 287
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->getAtMovie()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 288
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->getAtMovie()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 292
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->theMovieDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;

    if-eqz v0, :cond_1

    .line 293
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->getReference()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 295
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->getAtMovie()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 296
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->getAtMovie()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImdbId()Ljava/lang/String;
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->synoVideoDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;

    if-eqz v0, :cond_0

    .line 305
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->getReference()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->getImdb()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 308
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->getImdb()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->theMovieDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;

    if-eqz v0, :cond_1

    .line 313
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->getReference()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 315
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->getImdb()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 316
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->getImdb()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRating()F
    .locals 3

    .line 325
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->synoVideoDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;

    if-eqz v0, :cond_0

    .line 326
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->getRating()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 328
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;->getSynoVideoRating()F

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 331
    :goto_0
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->theMovieDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;

    if-eqz v1, :cond_1

    .line 332
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->getRating()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 334
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;->getSynoVideoRating()F

    move-result v2

    cmpl-float v2, v2, v0

    if-lez v2, :cond_1

    .line 335
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;->getSynoVideoRating()F

    move-result v0

    .line 339
    :cond_1
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->theTVDb:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;

    if-eqz v1, :cond_2

    .line 340
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->getRating()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 342
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;->getSynoVideoRating()F

    move-result v2

    cmpl-float v2, v2, v0

    if-lez v2, :cond_2

    .line 343
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;->getSynoVideoRating()F

    move-result v0

    :cond_2
    return v0
.end method
