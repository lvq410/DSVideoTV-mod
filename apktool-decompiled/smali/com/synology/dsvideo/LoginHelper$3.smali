.class Lcom/synology/dsvideo/LoginHelper$3;
.super Lcom/synology/sylib/net/NetworkTask;
.source "LoginHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LoginHelper;->loginInternal(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/sylib/net/NetworkTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Lcom/synology/dsvideo/model/vo/LoginVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/LoginHelper;

.field final synthetic val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field final synthetic val$testSession:Z


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/LoginHelper;Lcom/synology/dsvideo/net/WebApiConnectionManager;Z)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper$3;->this$0:Lcom/synology/dsvideo/LoginHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/LoginHelper$3;->val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    iput-boolean p3, p0, Lcom/synology/dsvideo/LoginHelper$3;->val$testSession:Z

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/vo/LoginVo;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper$3;->val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    iget-object v1, p0, Lcom/synology/dsvideo/LoginHelper$3;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/LoginHelper;->access$100(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/model/LoginData;

    move-result-object v1

    iget-boolean v2, p0, Lcom/synology/dsvideo/LoginHelper$3;->val$testSession:Z

    iget-object v3, p0, Lcom/synology/dsvideo/LoginHelper$3;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {v3}, Lcom/synology/dsvideo/LoginHelper;->access$200(Lcom/synology/dsvideo/LoginHelper;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/synology/dsvideo/LoginHelper$3;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {v4}, Lcom/synology/dsvideo/LoginHelper;->access$300(Lcom/synology/dsvideo/LoginHelper;)Z

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->login(Lcom/synology/dsvideo/model/LoginData;ZLjava/lang/String;Z)Lcom/synology/dsvideo/model/vo/LoginVo;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Lcom/synology/dsvideo/LoginHelper$3;->doNetworkAction()Lcom/synology/dsvideo/model/vo/LoginVo;

    move-result-object v0

    return-object v0
.end method
