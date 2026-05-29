.class public Lcom/synology/sylib/history/task/FindHost;
.super Lcom/synology/sylib/history/task/AbstractThreadWork;
.source "FindHost.java"


# static fields
.field private static final BROADCAST_COUNT:I = 0x4

.field public static final CLIENT_TIMEOUT:I = 0x320

.field public static final SERVER_TIMEOUT:I = 0x12c0

.field public static final TAG:Ljava/lang/String; = "FindHost"

.field private static clientData:[B


# instance fields
.field private isWorking:Z

.field private mapDSInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/history/task/NASInfo;",
            ">;"
        }
    .end annotation
.end field

.field socketServer:Ljava/net/DatagramSocket;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 147
    fill-array-data v0, :array_0

    sput-object v0, Lcom/synology/sylib/history/task/FindHost;->clientData:[B

    return-void

    :array_0
    .array-data 1
        0x12t
        0x34t
        0x56t
        0x78t
        0x53t
        0x59t
        0x4et
        0x4ft
        0x1t
        0x4t
        0x1t
        0x0t
        0x0t
        0x0t
        -0x5ct
        0x4t
        0x0t
        0x0t
        0x2t
        0x1t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Lcom/synology/sylib/history/task/AbstractThreadWork;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lcom/synology/sylib/history/task/FindHost;->isWorking:Z

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/history/task/FindHost;->mapDSInfo:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/history/task/FindHost;)Ljava/util/Map;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/synology/sylib/history/task/FindHost;->mapDSInfo:Ljava/util/Map;

    return-object p0
.end method

.method private doBroadCast()V
    .locals 6

    .line 131
    :try_start_0
    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0}, Ljava/net/DatagramSocket;-><init>()V

    const/4 v1, 0x1

    .line 133
    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    .line 134
    invoke-static {}, Lcom/synology/sylib/history/task/FindHost;->getClientInfo()[B

    move-result-object v1

    .line 135
    new-instance v2, Ljava/net/DatagramPacket;

    array-length v3, v1

    .line 136
    invoke-virtual {p0}, Lcom/synology/sylib/history/task/FindHost;->getBroadcastAddress()Ljava/net/InetAddress;

    move-result-object v4

    const/16 v5, 0x270f

    invoke-direct {v2, v1, v3, v4, v5}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    .line 138
    invoke-virtual {v0, v2}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 139
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 143
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 141
    invoke-virtual {v0}, Ljava/net/SocketException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static getClientInfo()[B
    .locals 1

    .line 160
    sget-object v0, Lcom/synology/sylib/history/task/FindHost;->clientData:[B

    return-object v0
.end method


# virtual methods
.method getBroadcastAddress()Ljava/net/InetAddress;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    const/4 v3, -0x1

    .line 173
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 175
    :cond_0
    invoke-static {v1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    return-object v0
.end method

.method public getDSInfoList()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/history/task/NASInfo;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcom/synology/sylib/history/task/FindHost;->mapDSInfo:Ljava/util/Map;

    return-object v0
.end method

.method public isWorking()Z
    .locals 1

    .line 117
    iget-boolean v0, p0, Lcom/synology/sylib/history/task/FindHost;->isWorking:Z

    return v0
.end method

.method public onWorking()V
    .locals 12

    .line 89
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x1

    .line 93
    iput-boolean v2, p0, Lcom/synology/sylib/history/task/FindHost;->isWorking:Z

    const-wide/16 v2, 0x0

    const/4 v4, 0x4

    :goto_0
    if-lez v4, :cond_0

    .line 96
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long v7, v5, v2

    const-wide/16 v9, 0x320

    cmp-long v11, v7, v9

    if-lez v11, :cond_0

    .line 98
    invoke-direct {p0}, Lcom/synology/sylib/history/task/FindHost;->doBroadCast()V

    add-int/lit8 v4, v4, -0x1

    move-wide v2, v5

    .line 103
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x12c0

    sub-long/2addr v5, v0

    cmp-long v9, v7, v5

    if-gez v9, :cond_1

    goto :goto_1

    :cond_1
    const-wide/16 v5, 0x12c

    .line 108
    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :goto_1
    const/4 v0, 0x0

    .line 113
    iput-boolean v0, p0, Lcom/synology/sylib/history/task/FindHost;->isWorking:Z

    return-void
.end method

.method public postWork()V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/synology/sylib/history/task/FindHost;->socketServer:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->isBound()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/synology/sylib/history/task/FindHost;->socketServer:Ljava/net/DatagramSocket;

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    return-void
.end method

.method public preWork()V
    .locals 1

    .line 39
    new-instance v0, Lcom/synology/sylib/history/task/FindHost$1;

    invoke-direct {v0, p0}, Lcom/synology/sylib/history/task/FindHost$1;-><init>(Lcom/synology/sylib/history/task/FindHost;)V

    .line 76
    invoke-virtual {v0}, Lcom/synology/sylib/history/task/AbstractThreadWork;->startWork()V

    return-void
.end method
