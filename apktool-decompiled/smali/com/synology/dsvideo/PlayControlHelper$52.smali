.class Lcom/synology/dsvideo/PlayControlHelper$52;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->askResumeWatchStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 1252
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$52;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1255
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$52;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$600(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem$File;->getPosition()I

    move-result p2

    mul-int/lit16 p2, p2, 0x3e8

    int-to-long v0, p2

    invoke-static {p1, v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$4502(Lcom/synology/dsvideo/PlayControlHelper;J)J

    .line 1256
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$52;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2800(Lcom/synology/dsvideo/PlayControlHelper;)V

    return-void
.end method
