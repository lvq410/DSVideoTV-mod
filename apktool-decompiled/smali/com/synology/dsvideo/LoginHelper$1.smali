.class Lcom/synology/dsvideo/LoginHelper$1;
.super Ljava/lang/Object;
.source "LoginHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LoginHelper;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/LoginHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/LoginHelper;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper$1;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    .line 61
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$1;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/LoginHelper;->access$000(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/sylib/net/NetworkTask;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 62
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$1;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/LoginHelper;->access$000(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/sylib/net/NetworkTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    :cond_0
    return-void
.end method
