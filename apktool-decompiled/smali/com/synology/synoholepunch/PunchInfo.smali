.class public Lcom/synology/synoholepunch/PunchInfo;
.super Ljava/lang/Object;
.source "PunchInfo.java"


# static fields
.field public static final GLOBAL_SERVER_CN:I = 0x1

.field public static final GLOBAL_SERVER_WW:I = 0x0

.field private static final LIB_NAME:Ljava/lang/String; = "synoholepunch"

.field public static final SERVICE_TYPE_BEEDRIVE_HTTPS:I = 0x9

.field public static final SERVICE_TYPE_CLOUDSTATION:I = 0x7

.field public static final SERVICE_TYPE_DSM:I = 0x1

.field public static final SERVICE_TYPE_DSM_HTTPS:I = 0x2

.field public static final SERVICE_TYPE_HTTP:I = 0x3

.field public static final SERVICE_TYPE_HTTPS:I = 0x4

.field public static final SERVICE_TYPE_NO_OP:I = 0x0

.field public static final SERVICE_TYPE_VPNPLUS:I = 0x8

.field public static final SERVICE_TYPE_WEBDAV:I = 0x5

.field public static final SERVICE_TYPE_WEBDAV_HTTPS:I = 0x6


# instance fields
.field private connectedPort:I

.field private mGlobalServerSite:I

.field private urdObject:Ljava/lang/Long;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "synoholepunch"

    .line 22
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lcom/synology/synoholepunch/PunchInfo;->mGlobalServerSite:I

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Lcom/synology/synoholepunch/PunchInfo;->connectedPort:I

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/synology/synoholepunch/PunchInfo;->synopunchNew(II)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/synoholepunch/PunchInfo;->urdObject:Ljava/lang/Long;

    .line 35
    iput p3, p0, Lcom/synology/synoholepunch/PunchInfo;->mGlobalServerSite:I

    return-void
.end method

.method static synthetic access$002(Lcom/synology/synoholepunch/PunchInfo;I)I
    .locals 0

    .line 3
    iput p1, p0, Lcom/synology/synoholepunch/PunchInfo;->connectedPort:I

    return p1
.end method

.method private getWrapperCallback(Lcom/synology/synoholepunch/SynoPunchCallback;)Lcom/synology/synoholepunch/SynoPunchCallback;
    .locals 1

    .line 66
    new-instance v0, Lcom/synology/synoholepunch/PunchInfo$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/synoholepunch/PunchInfo$1;-><init>(Lcom/synology/synoholepunch/PunchInfo;Lcom/synology/synoholepunch/SynoPunchCallback;)V

    return-object v0
.end method

.method private native synopunchDelete(J)V
.end method

.method private native synopunchNew(II)J
.end method

.method private native synopunchStart(JLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lcom/synology/synoholepunch/SynoPunchCallback;)V
.end method

.method private native synopunchStop(J)V
.end method

.method private native synopunchTcpPort(J)I
.end method


# virtual methods
.method public delete()V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/synology/synoholepunch/PunchInfo;->urdObject:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/synology/synoholepunch/PunchInfo;->synopunchDelete(J)V

    return-void
.end method

.method public getTcpPort()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/synology/synoholepunch/PunchInfo;->connectedPort:I

    return v0
.end method

.method public start(Ljava/lang/String;Ljava/lang/String;IILcom/synology/synoholepunch/SynoPunchCallback;)V
    .locals 10

    .line 47
    invoke-static {}, Lcom/synology/synoholepunch/CertFileTask;->getCertFilePath()Ljava/lang/String;

    move-result-object v8

    .line 48
    iget-object v0, p0, Lcom/synology/synoholepunch/PunchInfo;->urdObject:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget v7, p0, Lcom/synology/synoholepunch/PunchInfo;->mGlobalServerSite:I

    invoke-direct {p0, p5}, Lcom/synology/synoholepunch/PunchInfo;->getWrapperCallback(Lcom/synology/synoholepunch/SynoPunchCallback;)Lcom/synology/synoholepunch/SynoPunchCallback;

    move-result-object v9

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v9}, Lcom/synology/synoholepunch/PunchInfo;->synopunchStart(JLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;Lcom/synology/synoholepunch/SynoPunchCallback;)V

    .line 49
    invoke-interface {p5}, Lcom/synology/synoholepunch/SynoPunchCallback;->URDClosed()V

    return-void
.end method

.method public stop()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/synology/synoholepunch/PunchInfo;->urdObject:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/synology/synoholepunch/PunchInfo;->synopunchStop(J)V

    return-void
.end method
