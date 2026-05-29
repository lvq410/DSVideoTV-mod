.class public Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;
.super Ljava/lang/Object;
.source "VideoVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Rating"
.end annotation


# instance fields
.field private synovideodb:F

.field private themoviedb:F

.field private thetvdb:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 375
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSynoVideoRating()F
    .locals 2

    .line 381
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;->synovideodb:F

    iget v1, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;->themoviedb:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v1, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;->thetvdb:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method
