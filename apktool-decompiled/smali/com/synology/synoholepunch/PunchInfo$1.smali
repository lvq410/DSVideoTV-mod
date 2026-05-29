.class Lcom/synology/synoholepunch/PunchInfo$1;
.super Ljava/lang/Object;
.source "PunchInfo.java"

# interfaces
.implements Lcom/synology/synoholepunch/SynoPunchCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/synoholepunch/PunchInfo;->getWrapperCallback(Lcom/synology/synoholepunch/SynoPunchCallback;)Lcom/synology/synoholepunch/SynoPunchCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/synoholepunch/PunchInfo;

.field final synthetic val$synoPunchCallback:Lcom/synology/synoholepunch/SynoPunchCallback;


# direct methods
.method constructor <init>(Lcom/synology/synoholepunch/PunchInfo;Lcom/synology/synoholepunch/SynoPunchCallback;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/synology/synoholepunch/PunchInfo$1;->this$0:Lcom/synology/synoholepunch/PunchInfo;

    iput-object p2, p0, Lcom/synology/synoholepunch/PunchInfo$1;->val$synoPunchCallback:Lcom/synology/synoholepunch/SynoPunchCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public URDClosed()V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/synology/synoholepunch/PunchInfo$1;->val$synoPunchCallback:Lcom/synology/synoholepunch/SynoPunchCallback;

    invoke-interface {v0}, Lcom/synology/synoholepunch/SynoPunchCallback;->URDClosed()V

    return-void
.end method

.method public URDConnected(I)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/synology/synoholepunch/PunchInfo$1;->this$0:Lcom/synology/synoholepunch/PunchInfo;

    invoke-static {v0, p1}, Lcom/synology/synoholepunch/PunchInfo;->access$002(Lcom/synology/synoholepunch/PunchInfo;I)I

    .line 70
    iget-object v0, p0, Lcom/synology/synoholepunch/PunchInfo$1;->val$synoPunchCallback:Lcom/synology/synoholepunch/SynoPunchCallback;

    invoke-interface {v0, p1}, Lcom/synology/synoholepunch/SynoPunchCallback;->URDConnected(I)V

    return-void
.end method

.method public URDIdleTimeout(II)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/synology/synoholepunch/PunchInfo$1;->val$synoPunchCallback:Lcom/synology/synoholepunch/SynoPunchCallback;

    invoke-interface {v0, p1, p2}, Lcom/synology/synoholepunch/SynoPunchCallback;->URDIdleTimeout(II)V

    return-void
.end method

.method public URDLog(Ljava/lang/String;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/synology/synoholepunch/PunchInfo$1;->val$synoPunchCallback:Lcom/synology/synoholepunch/SynoPunchCallback;

    invoke-interface {v0, p1}, Lcom/synology/synoholepunch/SynoPunchCallback;->URDLog(Ljava/lang/String;)V

    return-void
.end method
