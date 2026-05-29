.class public Lcom/synology/sylib/syhttp3/relay/RelayResult;
.super Ljava/lang/Object;
.source "RelayResult.java"


# instance fields
.field private mConnectivity:I

.field private mUrl:Ljava/net/URL;


# direct methods
.method public constructor <init>(Ljava/net/URL;I)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayResult;->mUrl:Ljava/net/URL;

    .line 14
    iput p2, p0, Lcom/synology/sylib/syhttp3/relay/RelayResult;->mConnectivity:I

    return-void
.end method


# virtual methods
.method public getConnectivity()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResult;->mConnectivity:I

    return v0
.end method

.method public getRealURL()Ljava/net/URL;
    .locals 1

    .line 22
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public getURL()Ljava/net/URL;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResult;->mUrl:Ljava/net/URL;

    return-object v0
.end method
