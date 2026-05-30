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

# [MOD] 客户端自算观看比例：服务端返回 0 但有 position 时自行计算
.method public getWatchRatio()F
    .locals 5

    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->watched_ratio:F

    # 如果服务端返回非 0，直接用服务端值
    const/4 v1, 0x0
    cmpl-float v1, v0, v1
    if-nez v1, :cond_return_v0

    # watched_ratio == 0，检查 files[0].position
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getFiles()[Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;
    move-result-object v1
    if-eqz v1, :cond_return_v0
    array-length v2, v1
    if-lez v2, :cond_return_v0

    # 获取 files[0]
    const/4 v2, 0x0
    aget-object v1, v1, v2

    # 获取 position (int, 秒)
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getPosition()I
    move-result v2
    if-lez v2, :cond_return_v0

    # 获取 duration (String, "HH:MM:SS")
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;->getDuration()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :cond_return_v0

    # 使用 Utils.getSecondsFromHMS 解析 duration
    invoke-static {v1}, Lcom/synology/dsvideo/Utils;->getSecondsFromHMS(Ljava/lang/String;)I
    move-result v1
    if-lez v1, :cond_return_v0

    # 计算 ratio = position / duration
    int-to-float v2, v2
    int-to-float v1, v1
    div-float v0, v2, v1

    # 限制在 0.0 ~ 1.0
    const/high16 v1, 0x3f800000    # 1.0f
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F
    move-result v0

    :cond_return_v0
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
