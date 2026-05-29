.class public Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;
.super Ljava/lang/Object;
.source "TimelineVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/TimelineVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Timeline"
.end annotation


# instance fields
.field date:Ljava/lang/String;

.field id:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDate()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;->date:Ljava/lang/String;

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

    .line 21
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;->id:Ljava/util/List;

    return-object v0
.end method
