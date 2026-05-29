.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$2;
.super Landroid/content/BroadcastReceiver;
.source "HomePageRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$2;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 68
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.TIME_TICK"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 69
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$2;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->access$100(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Ljava/text/SimpleDateFormat;

    move-result-object p2

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p2, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->setTitle(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
