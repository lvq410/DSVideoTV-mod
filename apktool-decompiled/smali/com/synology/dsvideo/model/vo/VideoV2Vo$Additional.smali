.class public Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;
.super Ljava/lang/Object;
.source "VideoV2Vo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/VideoV2Vo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Additional"
.end annotation


# instance fields
.field actor:[Ljava/lang/String;

.field collection:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Collection;",
            ">;"
        }
    .end annotation
.end field

.field director:[Ljava/lang/String;

.field extra:Ljava/lang/String;

.field private file:[Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;

.field genre:[Ljava/lang/String;

.field is_parental_controlled:Z

.field summary:Ljava/lang/String;

.field watched_ratio:F

.field writer:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->is_parental_controlled:Z

    return-void
.end method


# virtual methods
.method public getActors()[Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->actor:[Ljava/lang/String;

    return-object v0
.end method

.method public getAtMovieId()Ljava/lang/String;
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->extra:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 105
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->extra:Ljava/lang/String;

    const-class v2, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->getAtMovieId()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 110
    invoke-virtual {v0}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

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

    .line 81
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->collection:Ljava/util/List;

    return-object v0
.end method

.method public getDirectors()[Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->director:[Ljava/lang/String;

    return-object v0
.end method

.method public getExtra()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->extra:Ljava/lang/String;

    return-object v0
.end method

.method public getFiles()[Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->file:[Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;

    return-object v0
.end method

.method public getGenres()[Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->genre:[Ljava/lang/String;

    return-object v0
.end method

.method public getImdbId()Ljava/lang/String;
    .locals 3

    .line 89
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->extra:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 91
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->extra:Ljava/lang/String;

    const-class v2, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->getImdbId()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 96
    invoke-virtual {v0}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRating()F
    .locals 3

    .line 117
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->extra:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 119
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->extra:Ljava/lang/String;

    const-class v2, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;

    if-eqz v0, :cond_0

    .line 121
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoVo$Extra;->getRating()F

    move-result v0
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 124
    invoke-virtual {v0}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    return v0
.end method

.method public getSummary()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->summary:Ljava/lang/String;

    return-object v0
.end method

.method public getWatchRatio()F
    .locals 1

    .line 131
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->watched_ratio:F

    return v0
.end method

.method public getWriters()[Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->writer:[Ljava/lang/String;

    return-object v0
.end method

.method public isParentalControlled()Z
    .locals 1

    .line 135
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->is_parental_controlled:Z

    return v0
.end method
