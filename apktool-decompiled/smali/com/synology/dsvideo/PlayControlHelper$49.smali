.class Lcom/synology/dsvideo/PlayControlHelper$49;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->handleParentControlError(I)V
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

    .line 1130
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$49;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnCanceled()V
    .locals 1

    .line 1136
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$49;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$4300(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1137
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$49;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$4300(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;->onGiveUpInputPinCode()V

    :cond_0
    return-void
.end method

.method public OnPinCodeEntered()V
    .locals 1

    .line 1132
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$49;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$2800(Lcom/synology/dsvideo/PlayControlHelper;)V

    return-void
.end method
