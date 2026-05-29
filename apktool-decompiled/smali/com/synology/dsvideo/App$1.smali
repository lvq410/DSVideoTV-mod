.class Lcom/synology/dsvideo/App$1;
.super Ljava/lang/Object;
.source "App.java"

# interfaces
.implements Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/App;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/App;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/App;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/synology/dsvideo/App$1;->this$0:Lcom/synology/dsvideo/App;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackground()V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/synology/dsvideo/App$1;->this$0:Lcom/synology/dsvideo/App;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/App;->access$002(Lcom/synology/dsvideo/App;Z)Z

    return-void
.end method

.method public onForeground()V
    .locals 2

    .line 65
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.synology.sylib.syhttp3.UPDATE_RELAY"

    .line 66
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 67
    iget-object v1, p0, Lcom/synology/dsvideo/App$1;->this$0:Lcom/synology/dsvideo/App;

    invoke-virtual {v1, v0}, Lcom/synology/dsvideo/App;->sendBroadcast(Landroid/content/Intent;)V

    .line 69
    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->clearPinCode()V

    .line 70
    iget-object v0, p0, Lcom/synology/dsvideo/App$1;->this$0:Lcom/synology/dsvideo/App;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/synology/dsvideo/App;->access$002(Lcom/synology/dsvideo/App;Z)Z

    return-void
.end method
