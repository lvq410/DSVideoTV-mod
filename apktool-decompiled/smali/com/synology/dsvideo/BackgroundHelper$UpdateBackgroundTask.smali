.class Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;
.super Ljava/util/TimerTask;
.source "BackgroundHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/BackgroundHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UpdateBackgroundTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/BackgroundHelper;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/BackgroundHelper;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;->this$0:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/BackgroundHelper;Lcom/synology/dsvideo/BackgroundHelper$1;)V
    .locals 0

    .line 132
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;-><init>(Lcom/synology/dsvideo/BackgroundHelper;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;->this$0:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/BackgroundHelper;->access$300(Lcom/synology/dsvideo/BackgroundHelper;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask$1;-><init>(Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
