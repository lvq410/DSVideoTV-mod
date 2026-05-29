.class public Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;
.super Ljava/lang/Object;
.source "ServerVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "InterfaceVo"
.end annotation


# instance fields
.field private ip:Ljava/lang/String;

.field private ipv6:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;",
            ">;"
        }
    .end annotation
.end field

.field private mask:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;


# direct methods
.method public constructor <init>(Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->this$0:Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIP()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->ip:Ljava/lang/String;

    return-object v0
.end method

.method public getIPv6()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->ipv6:Ljava/util/List;

    return-object v0
.end method

.method public getMask()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->mask:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->name:Ljava/lang/String;

    return-object v0
.end method
