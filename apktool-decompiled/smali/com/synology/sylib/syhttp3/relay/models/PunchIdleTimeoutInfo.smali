.class public Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;
.super Ljava/lang/Object;
.source "PunchIdleTimeoutInfo.java"


# instance fields
.field private mPort:I

.field private mServerID:Ljava/lang/String;

.field private mServiceID:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->mServerID:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->mServiceID:Ljava/lang/String;

    .line 15
    iput p3, p0, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->mPort:I

    return-void
.end method


# virtual methods
.method public getPort()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->mPort:I

    return v0
.end method

.method public getServerID()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->mServerID:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceID()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->mServiceID:Ljava/lang/String;

    return-object v0
.end method
