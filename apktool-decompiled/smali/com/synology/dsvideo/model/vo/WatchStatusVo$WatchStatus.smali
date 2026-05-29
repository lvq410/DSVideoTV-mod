.class public Lcom/synology/dsvideo/model/vo/WatchStatusVo$WatchStatus;
.super Ljava/lang/Object;
.source "WatchStatusVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/WatchStatusVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WatchStatus"
.end annotation


# instance fields
.field last_update:J

.field position:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLastUpdate()J
    .locals 2

    .line 14
    iget-wide v0, p0, Lcom/synology/dsvideo/model/vo/WatchStatusVo$WatchStatus;->last_update:J

    return-wide v0
.end method

.method public getPosition()I
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/WatchStatusVo$WatchStatus;->position:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
