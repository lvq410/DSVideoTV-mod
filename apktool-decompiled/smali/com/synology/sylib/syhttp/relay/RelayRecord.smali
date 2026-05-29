.class public Lcom/synology/sylib/syhttp/relay/RelayRecord;
.super Ljava/lang/Object;
.source "RelayRecord.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RelayRecord"


# instance fields
.field private mConnectivity:I

.field private mPingPongPaths:[Ljava/lang/String;

.field private mRealPingPongPath:Ljava/lang/String;

.field private mRealURL:Ljava/net/URL;

.field private mRelayRegion:Ljava/lang/String;

.field private mServerId:Ljava/lang/String;

.field private mServerId2:Ljava/lang/String;

.field private mServiceIds:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p2, :cond_1

    .line 49
    array-length v0, p2

    if-lez v0, :cond_1

    if-eqz p3, :cond_0

    .line 52
    array-length v0, p3

    if-lez v0, :cond_0

    .line 56
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId:Ljava/lang/String;

    .line 57
    iput-object p2, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    .line 58
    iput-object p3, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    const/4 p1, 0x0

    .line 59
    iput p1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mConnectivity:I

    return-void

    .line 53
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "pingPongPath is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 50
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "serviceIds is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 47
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "quickConnectId is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static clone(Lcom/synology/sylib/syhttp/relay/RelayRecord;)Lcom/synology/sylib/syhttp/relay/RelayRecord;
    .locals 4

    if-eqz p0, :cond_0

    .line 115
    new-instance v0, Lcom/synology/sylib/syhttp/relay/RelayRecord;

    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getServerId()Ljava/lang/String;

    move-result-object v1

    .line 116
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getServiceIds()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getPingPongPaths()[Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/synology/sylib/syhttp/relay/RelayRecord;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 117
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->setRealURL(Ljava/net/URL;)V

    .line 118
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getRealPingPongPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->setRealPingPongPath(Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getConnectivity()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->setConnectivity(I)V

    return-object v0

    .line 113
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "oldRecord == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static decode(Ljava/lang/String;)Lcom/synology/sylib/syhttp/relay/RelayRecord;
    .locals 2

    .line 141
    invoke-static {p0}, Lcom/synology/sylib/util/HashUtils;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p0

    .line 142
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 145
    :try_start_0
    new-instance p0, Ljava/io/ObjectInputStream;

    invoke-direct {p0, v0}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 146
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 150
    sget-object v0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->TAG:Ljava/lang/String;

    const-string v1, "ClassNotFoundException in decode"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p0

    .line 148
    sget-object v0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->TAG:Ljava/lang/String;

    const-string v1, "IOException in decode"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 165
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId:Ljava/lang/String;

    .line 166
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    .line 167
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    .line 168
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/URL;

    iput-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    .line 169
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mConnectivity:I

    .line 170
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 157
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 158
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 159
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 160
    iget v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mConnectivity:I

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 161
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 20
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public compareTo(Ljava/lang/String;)I
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public encode()Ljava/lang/String;
    .locals 3

    .line 129
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 131
    :try_start_0
    new-instance v1, Ljava/io/ObjectOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 132
    invoke-virtual {v1, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/util/HashUtils;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 134
    sget-object v1, Lcom/synology/sylib/syhttp/relay/RelayRecord;->TAG:Ljava/lang/String;

    const-string v2, "IOException in encode"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eqz p1, :cond_2

    .line 175
    instance-of v0, p1, Lcom/synology/sylib/syhttp/relay/RelayRecord;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 182
    :cond_1
    check-cast p1, Lcom/synology/sylib/syhttp/relay/RelayRecord;

    .line 183
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId:Ljava/lang/String;

    .line 184
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    .line 185
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append([Ljava/lang/Object;[Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    iget-object p1, p1, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    .line 186
    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append([Ljava/lang/Object;[Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    .line 191
    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getConnectivity()I
    .locals 1

    .line 97
    iget v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mConnectivity:I

    return v0
.end method

.method public getPingPongPaths()[Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    return-object v0
.end method

.method public getRealPingPongPath()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRealPingPongPath:Ljava/lang/String;

    return-object v0
.end method

.method public getRealURL()Ljava/net/URL;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    return-object v0
.end method

.method public getRelayRegion()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    return-object v0
.end method

.method public getServerId()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId:Ljava/lang/String;

    return-object v0
.end method

.method public getServerId2()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId2:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceIds()[Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    return-object v0
.end method

.method public setConnectivity(I)V
    .locals 0

    .line 100
    iput p1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mConnectivity:I

    return-void
.end method

.method public setRealPingPongPath(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRealPingPongPath:Ljava/lang/String;

    return-void
.end method

.method public setRealURL(Ljava/net/URL;)V
    .locals 2

    .line 78
    iput-object p1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    .line 79
    sget-object p1, Lcom/synology/sylib/syhttp/relay/RelayRecord;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "real url: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setRelayRegion(Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    return-void
.end method

.method public setServerId2(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;->mServerId2:Ljava/lang/String;

    return-void
.end method
