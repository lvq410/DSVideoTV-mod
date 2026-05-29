.class public Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;
.super Ljava/lang/Object;
.source "ExternalVo.java"


# instance fields
.field private ip:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIP()Ljava/lang/String;
    .locals 1

    .line 6
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;->ip:Ljava/lang/String;

    return-object v0
.end method
