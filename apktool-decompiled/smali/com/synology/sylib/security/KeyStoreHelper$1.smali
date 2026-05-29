.class Lcom/synology/sylib/security/KeyStoreHelper$1;
.super Ljava/lang/Object;
.source "KeyStoreHelper.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/security/KeyStoreHelper;->initWithFutureTask()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/security/KeyStoreHelper;


# direct methods
.method constructor <init>(Lcom/synology/sylib/security/KeyStoreHelper;)V
    .locals 0

    .line 646
    iput-object p1, p0, Lcom/synology/sylib/security/KeyStoreHelper$1;->this$0:Lcom/synology/sylib/security/KeyStoreHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Boolean;
    .locals 1

    .line 649
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 650
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper$1;->this$0:Lcom/synology/sylib/security/KeyStoreHelper;

    invoke-static {v0}, Lcom/synology/sylib/security/KeyStoreHelper;->access$100(Lcom/synology/sylib/security/KeyStoreHelper;)V

    const/4 v0, 0x1

    .line 656
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 646
    invoke-virtual {p0}, Lcom/synology/sylib/security/KeyStoreHelper$1;->call()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
