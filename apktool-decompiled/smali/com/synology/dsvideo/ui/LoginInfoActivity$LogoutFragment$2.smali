.class Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$2;
.super Ljava/lang/Object;
.source "LoginInfoActivity.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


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
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$2;->this$0:Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 164
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$2;->onComplete(Ljava/lang/Void;)V

    return-void
.end method

.method public onComplete(Ljava/lang/Void;)V
    .locals 0

    return-void
.end method
