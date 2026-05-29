.class public Lcom/synology/dsvideo/model/CipherData;
.super Ljava/lang/Object;
.source "CipherData.java"


# instance fields
.field private cipherkey:Ljava/lang/String;

.field private ciphertoken:Ljava/lang/String;

.field private public_key:Ljava/lang/String;

.field private server_time:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCipherKey()Ljava/lang/String;
    .locals 1

    .line 6
    iget-object v0, p0, Lcom/synology/dsvideo/model/CipherData;->cipherkey:Ljava/lang/String;

    return-object v0
.end method

.method public getCipherToken()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/synology/dsvideo/model/CipherData;->ciphertoken:Ljava/lang/String;

    return-object v0
.end method

.method public getPublicKey()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/synology/dsvideo/model/CipherData;->public_key:Ljava/lang/String;

    return-object v0
.end method

.method public getServerTime()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/synology/dsvideo/model/CipherData;->server_time:I

    return v0
.end method
