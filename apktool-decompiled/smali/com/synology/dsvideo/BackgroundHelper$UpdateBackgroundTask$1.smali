.class Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask$1;
.super Ljava/lang/Object;
.source "BackgroundHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask$1;->this$1:Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask$1;->this$1:Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;

    iget-object v0, v0, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;->this$0:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->updateBackground()V

    return-void
.end method
