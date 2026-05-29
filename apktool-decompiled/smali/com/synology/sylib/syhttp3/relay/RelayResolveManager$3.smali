.class Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;
.super Ljava/lang/Object;
.source "RelayResolveManager.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->newCallable(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Z)Ljava/util/concurrent/Callable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/synology/sylib/syhttp3/relay/RelayRecord;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

.field final synthetic val$record:Lcom/synology/sylib/syhttp3/relay/RelayRecord;

.field final synthetic val$serverId:Ljava/lang/String;

.field final synthetic val$testConnection:Z


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;ZLjava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    iput-boolean p2, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$testConnection:Z

    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$serverId:Ljava/lang/String;

    iput-object p4, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$record:Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 152
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$testConnection:Z

    if-eqz v0, :cond_0

    .line 153
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$serverId:Ljava/lang/String;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$record:Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    invoke-static {v0, v1, v2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->access$100(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 156
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "connection("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$record:Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    invoke-virtual {v2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ") is still available, skip quick connection."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$record:Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    return-object v0

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$serverId:Ljava/lang/String;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->val$record:Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    invoke-static {v0, v1, v2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->access$300(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;->call()Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v0

    return-object v0
.end method
