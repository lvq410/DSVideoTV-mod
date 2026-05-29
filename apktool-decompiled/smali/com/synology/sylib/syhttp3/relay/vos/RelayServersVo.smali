.class public Lcom/synology/sylib/syhttp3/relay/vos/RelayServersVo;
.super Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;
.source "RelayServersVo.java"


# instance fields
.field private sites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;-><init>()V

    return-void
.end method


# virtual methods
.method public getSites()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 8
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/RelayServersVo;->sites:Ljava/util/List;

    return-object v0
.end method
