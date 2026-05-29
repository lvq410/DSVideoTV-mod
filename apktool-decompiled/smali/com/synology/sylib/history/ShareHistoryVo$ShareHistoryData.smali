.class public Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;
.super Ljava/lang/Object;
.source "ShareHistoryVo.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/ShareHistoryVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ShareHistoryData"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;",
        ">;"
    }
.end annotation


# instance fields
.field private mAccount:Ljava/lang/String;

.field private mAddress:Ljava/lang/String;

.field private mExtraData:Lcom/synology/sylib/history/HistoryExtraData;

.field private mPassword:Ljava/lang/String;

.field private mPath:Ljava/lang/String;

.field private mTimeStamp:J


# direct methods
.method public constructor <init>(Lcom/synology/sylib/history/HistoryRecord;)V
    .locals 2

    const-string v0, "com.synology.dsaudio"

    const/4 v1, 0x0

    .line 126
    invoke-direct {p0, v0, p1, v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;-><init>(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V
    .locals 10

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 118
    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mAddress:Ljava/lang/String;

    .line 119
    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mAccount:Ljava/lang/String;

    .line 120
    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mPath:Ljava/lang/String;

    .line 121
    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mPassword:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 122
    iput-wide v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mTimeStamp:J

    .line 130
    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->getAddress()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mAddress:Ljava/lang/String;

    .line 131
    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mAccount:Ljava/lang/String;

    .line 132
    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mPath:Ljava/lang/String;

    .line 133
    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->getPassword()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mPassword:Ljava/lang/String;

    .line 134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mTimeStamp:J

    .line 135
    new-instance v0, Lcom/synology/sylib/history/HistoryExtraData;

    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->getService()Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-result-object v4

    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->getHttpPort()I

    move-result v5

    .line 136
    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->getHttpsPort()I

    move-result v6

    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->isHttps()Z

    move-result v7

    invoke-virtual {p2}, Lcom/synology/sylib/history/HistoryRecord;->getSession()Ljava/lang/String;

    move-result-object v9

    move-object v2, v0

    move-object v3, p1

    move v8, p3

    invoke-direct/range {v2 .. v9}, Lcom/synology/sylib/history/HistoryExtraData;-><init>(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryManager$SynoService;IIZZLjava/lang/String;)V

    iput-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mExtraData:Lcom/synology/sylib/history/HistoryExtraData;

    return-void
.end method

.method public static convertToHistoryRecord(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)Lcom/synology/sylib/history/HistoryRecord;
    .locals 1

    const/4 v0, 0x0

    .line 140
    invoke-static {p0, p1, v0}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->convertToHistoryRecord(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Z)Lcom/synology/sylib/history/HistoryRecord;

    move-result-object p0

    return-object p0
.end method

.method public static convertToHistoryRecord(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Z)Lcom/synology/sylib/history/HistoryRecord;
    .locals 11

    .line 144
    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getExtraData()Lcom/synology/sylib/history/HistoryExtraData;

    move-result-object v0

    .line 145
    invoke-virtual {v0, p0}, Lcom/synology/sylib/history/HistoryExtraData;->getIsHttpsByApp(Ljava/lang/String;)Z

    move-result v8

    .line 146
    invoke-virtual {v0, p0}, Lcom/synology/sylib/history/HistoryExtraData;->getIsSavePasswordByApp(Ljava/lang/String;)Z

    move-result v1

    .line 147
    invoke-virtual {v0, p0}, Lcom/synology/sylib/history/HistoryExtraData;->getHttpPortByApp(Ljava/lang/String;)I

    move-result v5

    .line 148
    invoke-virtual {v0, p0}, Lcom/synology/sylib/history/HistoryExtraData;->getHttpsPortByApp(Ljava/lang/String;)I

    move-result v6

    .line 149
    invoke-virtual {v0, p0}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceByApp(Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-result-object v9

    if-nez p2, :cond_1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, ""

    goto :goto_1

    .line 152
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPassword()Ljava/lang/String;

    move-result-object p2

    :goto_1
    move-object v7, p2

    .line 154
    invoke-virtual {v0, p0}, Lcom/synology/sylib/history/HistoryExtraData;->getSessionByApp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 155
    new-instance p0, Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getAccount()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPath()Ljava/lang/String;

    move-result-object v4

    move-object v1, p0

    invoke-direct/range {v1 .. v10}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;Ljava/lang/String;)V

    return-object p0
.end method

.method public static getLatestLoginFullInfo(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)Lcom/synology/sylib/history/HistoryRecord;
    .locals 12

    .line 160
    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getExtraData()Lcom/synology/sylib/history/HistoryExtraData;

    move-result-object p0

    .line 161
    invoke-virtual {p0}, Lcom/synology/sylib/history/HistoryExtraData;->getFirstDSMapp()Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    const/4 v9, 0x0

    goto :goto_0

    .line 162
    :cond_0
    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->isHttps()Z

    move-result v1

    move v9, v1

    :goto_0
    if-nez v0, :cond_1

    .line 163
    sget-object v1, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->getService()Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-result-object v1

    :goto_1
    move-object v10, v1

    .line 164
    invoke-virtual {p0, v10}, Lcom/synology/sylib/history/HistoryExtraData;->getServicePorts(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Lcom/synology/sylib/history/HistoryExtraData$Ports;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryExtraData$Ports;->getHttpPort()I

    move-result v6

    .line 165
    invoke-virtual {p0, v10}, Lcom/synology/sylib/history/HistoryExtraData;->getServicePorts(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Lcom/synology/sylib/history/HistoryExtraData$Ports;

    move-result-object p0

    invoke-virtual {p0}, Lcom/synology/sylib/history/HistoryExtraData$Ports;->getHttpsPort()I

    move-result v7

    .line 166
    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPassword()Ljava/lang/String;

    move-result-object v8

    if-nez v0, :cond_2

    const-string p0, ""

    goto :goto_2

    .line 167
    :cond_2
    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->getSession()Ljava/lang/String;

    move-result-object p0

    :goto_2
    move-object v11, p0

    .line 168
    new-instance p0, Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getAccount()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPath()Ljava/lang/String;

    move-result-object v5

    move-object v2, p0

    invoke-direct/range {v2 .. v11}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)I
    .locals 2

    .line 224
    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getTimeStamp()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getTimeStamp()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Long;->compareTo(Ljava/lang/Long;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 117
    check-cast p1, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->compareTo(Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)I

    move-result p1

    return p1
.end method

.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mAccount:Ljava/lang/String;

    return-object v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getExtraData()Lcom/synology/sylib/history/HistoryExtraData;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mExtraData:Lcom/synology/sylib/history/HistoryExtraData;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mPassword:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeStamp()J
    .locals 2

    .line 210
    iget-wide v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mTimeStamp:J

    return-wide v0
.end method

.method public setAccount(Ljava/lang/String;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mAccount:Ljava/lang/String;

    return-void
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mAddress:Ljava/lang/String;

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mPassword:Ljava/lang/String;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mPath:Ljava/lang/String;

    return-void
.end method

.method public setTimeStamp(J)V
    .locals 0

    .line 214
    iput-wide p1, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mTimeStamp:J

    return-void
.end method

.method public updateExtra(Ljava/lang/String;Lcom/synology/sylib/history/HistoryExtraData;)V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->mExtraData:Lcom/synology/sylib/history/HistoryExtraData;

    invoke-virtual {v0, p1, p2}, Lcom/synology/sylib/history/HistoryExtraData;->update(Ljava/lang/String;Lcom/synology/sylib/history/HistoryExtraData;)V

    return-void
.end method
