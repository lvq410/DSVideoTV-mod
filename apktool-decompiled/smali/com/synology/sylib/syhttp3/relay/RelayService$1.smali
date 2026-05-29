.class Lcom/synology/sylib/syhttp3/relay/RelayService$1;
.super Ljava/lang/Object;
.source "RelayService.java"

# interfaces
.implements Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/relay/RelayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/RelayService;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/RelayService;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayService$1;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectFail(Ljava/io/IOException;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayService$1;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/RelayService;->onConnectFail(Ljava/io/IOException;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V

    return-void
.end method

.method public onConnectivityChanged(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayService$1;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/RelayService;->onConnectivityChanged(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V

    return-void
.end method

.method public onPunchTimeout(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayService$1;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/RelayService;->onPunchTimeout(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
