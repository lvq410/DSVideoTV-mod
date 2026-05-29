.class public Lcom/synology/dsvideo/player/Subtitle$Line;
.super Ljava/lang/Object;
.source "Subtitle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/player/Subtitle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Line"
.end annotation


# instance fields
.field from:J

.field text:Ljava/lang/String;

.field to:J


# direct methods
.method public constructor <init>(JJLjava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-wide p1, p0, Lcom/synology/dsvideo/player/Subtitle$Line;->from:J

    .line 21
    iput-wide p3, p0, Lcom/synology/dsvideo/player/Subtitle$Line;->to:J

    .line 22
    iput-object p5, p0, Lcom/synology/dsvideo/player/Subtitle$Line;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getFrom()J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/synology/dsvideo/player/Subtitle$Line;->from:J

    return-wide v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/synology/dsvideo/player/Subtitle$Line;->text:Ljava/lang/String;

    return-object v0
.end method

.method public getTo()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/synology/dsvideo/player/Subtitle$Line;->to:J

    return-wide v0
.end method
