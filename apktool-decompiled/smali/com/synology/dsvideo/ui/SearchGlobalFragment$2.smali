.class Lcom/synology/dsvideo/ui/SearchGlobalFragment$2;
.super Ljava/lang/Object;
.source "SearchGlobalFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/SpeechRecognitionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/SearchGlobalFragment;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$2;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public recognizeSpeech()V
    .locals 3

    .line 139
    :try_start_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$2;->this$0:Lcom/synology/dsvideo/ui/SearchGlobalFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getRecognizerIntent()Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x10

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "SearchGlobalFragment"

    const-string v2, "Cannot find activity for speech recognizer"

    .line 141
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
