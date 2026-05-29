.class Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "CustomVerticalGridFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 68
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->notifyDataChanged()V

    return-void
.end method
