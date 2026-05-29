.class public Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;
.super Ljava/lang/Object;
.source "IPv6Vo.java"


# instance fields
.field private addr_type:I

.field private address:Ljava/lang/String;

.field private prefix_length:I

.field private scope:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAddrType()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;->addr_type:I

    return v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getPrefixLength()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;->prefix_length:I

    return v0
.end method

.method public getScope()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;->scope:Ljava/lang/String;

    return-object v0
.end method
