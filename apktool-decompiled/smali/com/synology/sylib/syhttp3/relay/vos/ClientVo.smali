.class public Lcom/synology/sylib/syhttp3/relay/vos/ClientVo;
.super Ljava/lang/Object;
.source "ClientVo.java"


# instance fields
.field private external:Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getExternal()Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;
    .locals 1

    .line 6
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ClientVo;->external:Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;

    return-object v0
.end method
