.class public Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;
.super Ljava/lang/Object;
.source "VideoVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/VideoVo$Extra;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DB"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;,
        Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;
    }
.end annotation


# instance fields
.field private rating:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;

.field private reference:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRating()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;
    .locals 1

    .line 359
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->rating:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Rating;

    return-object v0
.end method

.method public getReference()Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;
    .locals 1

    .line 355
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB;->reference:Lcom/synology/dsvideo/model/vo/VideoVo$Extra$DB$Reference;

    return-object v0
.end method
