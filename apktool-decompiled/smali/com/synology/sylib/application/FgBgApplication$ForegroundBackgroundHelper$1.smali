.class Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;
.super Ljava/lang/Object;
.source "FgBgApplication.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->delayToDetermineBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;


# direct methods
.method constructor <init>(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;->this$1:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 133
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;->this$1:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    invoke-static {v0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->access$100(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)Z

    move-result v0

    .line 134
    iget-object v1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;->this$1:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    invoke-static {v1}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->access$400(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    if-nez v0, :cond_0

    .line 135
    invoke-static {}, Lcom/synology/sylib/application/FgBgApplication;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "foreground -> background"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;->this$1:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    invoke-static {v0, v2}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->access$502(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;Z)Z

    .line 139
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;->this$1:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    invoke-static {v0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->access$600(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)V

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;->this$1:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    invoke-static {v0, v2}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->access$402(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;Z)Z

    return-void
.end method
