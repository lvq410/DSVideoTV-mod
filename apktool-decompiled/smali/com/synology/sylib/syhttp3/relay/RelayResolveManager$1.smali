.class Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$1;
.super Ljava/lang/Object;
.source "RelayResolveManager.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$1;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$1;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    invoke-static {v0, p1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->access$000(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;)V

    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    check-cast p1, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$1;->accept(Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;)V

    return-void
.end method
