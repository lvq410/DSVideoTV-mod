.class public Lcom/synology/dsvideo/SubtitleOffsetManager;
.super Ljava/lang/Object;
.source "SubtitleOffsetManager.java"


# static fields
.field private static final OFFSET_UNIT:J = 0xfaL

.field private static sOffset:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decreaseOffset()V
    .locals 4

    .line 25
    sget-wide v0, Lcom/synology/dsvideo/SubtitleOffsetManager;->sOffset:J

    const-wide/16 v2, 0xfa

    sub-long/2addr v0, v2

    sput-wide v0, Lcom/synology/dsvideo/SubtitleOffsetManager;->sOffset:J

    return-void
.end method

.method public static getOffset()J
    .locals 2

    .line 9
    sget-wide v0, Lcom/synology/dsvideo/SubtitleOffsetManager;->sOffset:J

    return-wide v0
.end method

.method public static getOffsetSec()F
    .locals 2

    .line 13
    sget-wide v0, Lcom/synology/dsvideo/SubtitleOffsetManager;->sOffset:J

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public static increaseOffset()V
    .locals 4

    .line 21
    sget-wide v0, Lcom/synology/dsvideo/SubtitleOffsetManager;->sOffset:J

    const-wide/16 v2, 0xfa

    add-long/2addr v0, v2

    sput-wide v0, Lcom/synology/dsvideo/SubtitleOffsetManager;->sOffset:J

    return-void
.end method

.method public static setOffset(J)V
    .locals 0

    .line 17
    sput-wide p0, Lcom/synology/dsvideo/SubtitleOffsetManager;->sOffset:J

    return-void
.end method
