.class Lcom/synology/dsvideo/LoginHelper$6;
.super Ljava/lang/Object;
.source "LoginHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LoginHelper;->handleCertFingerprintError(Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/LoginHelper;

.field final synthetic val$hostname:Ljava/lang/String;

.field final synthetic val$receivedFingerprint:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/LoginHelper;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper$6;->this$0:Lcom/synology/dsvideo/LoginHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/LoginHelper$6;->val$hostname:Ljava/lang/String;

    iput-object p3, p0, Lcom/synology/dsvideo/LoginHelper$6;->val$receivedFingerprint:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 181
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$6;->val$hostname:Ljava/lang/String;

    iget-object p2, p0, Lcom/synology/dsvideo/LoginHelper$6;->val$receivedFingerprint:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->putFingerprint(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$6;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/LoginHelper;->access$1000(Lcom/synology/dsvideo/LoginHelper;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/synology/dsvideo/LoginHelper$6$1;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/LoginHelper$6$1;-><init>(Lcom/synology/dsvideo/LoginHelper$6;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
