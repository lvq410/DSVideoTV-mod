.class Lcom/synology/dsvideo/PlayControlHelper$68;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->openThirdPartyPlayer(Landroid/support/v4/app/Fragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$fragment:Landroid/support/v4/app/Fragment;

.field final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v4/app/Fragment;Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1618
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$68;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$68;->val$fragment:Landroid/support/v4/app/Fragment;

    iput-object p3, p0, Lcom/synology/dsvideo/PlayControlHelper$68;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1620
    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->skipClearPinCodeOnce()V

    .line 1621
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$68;->val$fragment:Landroid/support/v4/app/Fragment;

    iget-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$68;->val$intent:Landroid/content/Intent;

    const/16 v0, 0x54e

    invoke-virtual {p1, p2, v0}, Landroid/support/v4/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
