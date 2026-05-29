.class Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "TimelineRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/TimelineRowsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 65
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$000(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    return-void
.end method
