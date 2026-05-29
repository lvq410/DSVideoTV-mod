.class public Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;
.super Ljava/lang/Object;
.source "VideoVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Reference"
.end annotation


# instance fields
.field private atmovie:Ljava/lang/String;

.field private imdb:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 362
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAtMovie()Ljava/lang/String;
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->atmovie:Ljava/lang/String;

    return-object v0
.end method

.method public getImdb()Ljava/lang/String;
    .locals 1

    .line 371
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;->imdb:Ljava/lang/String;

    return-object v0
.end method
