.class Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$1;
.super Lcom/synology/sylib/net/NetworkTask;
.source "LoginInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->logout()V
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
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$1;->this$0:Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$1;->doNetworkAction()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected doNetworkAction()Ljava/lang/Void;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->logout()V

    const/4 v0, 0x0

    return-object v0
.end method
