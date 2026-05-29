.class public Lcom/synology/dsvideo/model/VideoItem$Additional;
.super Ljava/lang/Object;
.source "VideoItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/VideoItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Additional"
.end annotation


# instance fields
.field private actor:[Ljava/lang/String;

.field private atMovieId:Ljava/lang/String;

.field private collections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Collection;",
            ">;"
        }
    .end annotation
.end field

.field private director:[Ljava/lang/String;

.field private files:[Lcom/synology/dsvideo/model/VideoItem$File;

.field private genre:[Ljava/lang/String;

.field private imdbId:Ljava/lang/String;

.field private isParentalControlled:Z

.field private rating:F

.field private summary:Ljava/lang/String;

.field private watched_ratio:F

.field private writer:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFromVideoV2Vo(Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;)Lcom/synology/dsvideo/model/VideoItem$Additional;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 257
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/model/VideoItem$Additional;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;-><init>()V

    .line 258
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getGenres()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->genre:[Ljava/lang/String;

    .line 259
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getActors()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->actor:[Ljava/lang/String;

    .line 260
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getWriters()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->writer:[Ljava/lang/String;

    .line 261
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getDirectors()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->director:[Ljava/lang/String;

    .line 262
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getSummary()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->summary:Ljava/lang/String;

    .line 263
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getCollections()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->collections:Ljava/util/List;

    .line 264
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getImdbId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->imdbId:Ljava/lang/String;

    .line 265
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getAtMovieId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->atMovieId:Ljava/lang/String;

    .line 266
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getRating()F

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->rating:F

    .line 267
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getWatchRatio()F

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->watched_ratio:F

    .line 268
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->isParentalControlled()Z

    move-result v1

    iput-boolean v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->isParentalControlled:Z

    .line 270
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getFiles()[Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 272
    array-length v1, p0

    new-array v1, v1, [Lcom/synology/dsvideo/model/VideoItem$File;

    const/4 v2, 0x0

    .line 273
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    .line 274
    aget-object v3, p0, v2

    .line 275
    invoke-static {v3}, Lcom/synology/dsvideo/model/VideoItem$File;->createFromVideoVo(Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;)Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v3

    .line 276
    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 278
    :cond_1
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 279
    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem$Additional;->files:[Lcom/synology/dsvideo/model/VideoItem$File;

    :cond_2
    return-object v0
.end method


# virtual methods
.method public getActorString()Ljava/lang/String;
    .locals 2

    .line 315
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->actor:[Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    const-string v1, ", "

    .line 318
    invoke-static {v0, v1}, Lorg/apache/commons/lang3/StringUtils;->join([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getActors()[Ljava/lang/String;
    .locals 1

    .line 311
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->actor:[Ljava/lang/String;

    return-object v0
.end method

.method public getAtMovieId()Ljava/lang/String;
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->atMovieId:Ljava/lang/String;

    return-object v0
.end method

.method public getCollections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Collection;",
            ">;"
        }
    .end annotation

    .line 355
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->collections:Ljava/util/List;

    return-object v0
.end method

.method public getDirectorString()Ljava/lang/String;
    .locals 2

    .line 339
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->director:[Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    const-string v1, ", "

    .line 342
    invoke-static {v0, v1}, Lorg/apache/commons/lang3/StringUtils;->join([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDirectors()[Ljava/lang/String;
    .locals 1

    .line 335
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->director:[Ljava/lang/String;

    return-object v0
.end method

.method public getFiles()[Lcom/synology/dsvideo/model/VideoItem$File;
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->files:[Lcom/synology/dsvideo/model/VideoItem$File;

    return-object v0
.end method

.method public getGenreString()Ljava/lang/String;
    .locals 2

    .line 291
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->genre:[Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    const-string v1, " | "

    .line 294
    invoke-static {v0, v1}, Lorg/apache/commons/lang3/StringUtils;->join([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getGenreStringWithLimit(I)Ljava/lang/String;
    .locals 4

    .line 298
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->genre:[Ljava/lang/String;

    if-nez v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 301
    :cond_0
    array-length v1, v0

    const-string v2, " | "

    if-gt v1, p1, :cond_1

    .line 302
    invoke-static {v0, v2}, Lorg/apache/commons/lang3/StringUtils;->join([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 304
    :cond_1
    new-array v1, p1, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 305
    invoke-static {v0, v3, v1, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 306
    invoke-static {v1, v2}, Lorg/apache/commons/lang3/StringUtils;->join([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getGenres()[Ljava/lang/String;
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->genre:[Ljava/lang/String;

    return-object v0
.end method

.method public getImdbId()Ljava/lang/String;
    .locals 1

    .line 375
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->imdbId:Ljava/lang/String;

    return-object v0
.end method

.method public getRating()F
    .locals 1

    .line 371
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->rating:F

    return v0
.end method

.method public getSummary()Ljava/lang/String;
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->summary:Ljava/lang/String;

    return-object v0
.end method

.method public getWatchRatio()F
    .locals 1

    .line 363
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->watched_ratio:F

    return v0
.end method

.method public getWriterString()Ljava/lang/String;
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->writer:[Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    const-string v1, ", "

    .line 330
    invoke-static {v0, v1}, Lorg/apache/commons/lang3/StringUtils;->join([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWriters()[Ljava/lang/String;
    .locals 1

    .line 323
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->writer:[Ljava/lang/String;

    return-object v0
.end method

.method public isParentalControlled()Z
    .locals 1

    .line 383
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->isParentalControlled:Z

    return v0
.end method

.method public setCollections(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Collection;",
            ">;)V"
        }
    .end annotation

    .line 359
    iput-object p1, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->collections:Ljava/util/List;

    return-void
.end method

.method public setWatchRatio(F)V
    .locals 0

    .line 367
    iput p1, p0, Lcom/synology/dsvideo/model/VideoItem$Additional;->watched_ratio:F

    return-void
.end method
