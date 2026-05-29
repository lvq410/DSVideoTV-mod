.class public Lcom/synology/sylib/history/HistoryExtraData$Ports;
.super Ljava/lang/Object;
.source "HistoryExtraData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/HistoryExtraData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Ports"
.end annotation


# instance fields
.field private mHttpPort:I

.field private mHttpsPort:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    iput p1, p0, Lcom/synology/sylib/history/HistoryExtraData$Ports;->mHttpPort:I

    .line 152
    iput p2, p0, Lcom/synology/sylib/history/HistoryExtraData$Ports;->mHttpsPort:I

    return-void
.end method


# virtual methods
.method public getHttpPort()I
    .locals 1

    .line 156
    iget v0, p0, Lcom/synology/sylib/history/HistoryExtraData$Ports;->mHttpPort:I

    return v0
.end method

.method public getHttpsPort()I
    .locals 1

    .line 164
    iget v0, p0, Lcom/synology/sylib/history/HistoryExtraData$Ports;->mHttpsPort:I

    return v0
.end method

.method public setHttpPort(I)V
    .locals 0

    .line 160
    iput p1, p0, Lcom/synology/sylib/history/HistoryExtraData$Ports;->mHttpPort:I

    return-void
.end method

.method public setHttpsPort(I)V
    .locals 0

    .line 168
    iput p1, p0, Lcom/synology/sylib/history/HistoryExtraData$Ports;->mHttpsPort:I

    return-void
.end method
