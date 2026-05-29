.class Lcom/synology/dsvideo/LoginHelper$5;
.super Ljava/lang/Object;
.source "LoginHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LoginHelper;->loginInternal(Z)V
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

    .line 152
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper$5;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper$5;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/LoginHelper;->dismissProgressDialog()V

    .line 155
    instance-of v0, p1, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;

    if-eqz v0, :cond_0

    .line 156
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper$5;->this$0:Lcom/synology/dsvideo/LoginHelper;

    check-cast p1, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/LoginHelper;->access$600(Lcom/synology/dsvideo/LoginHelper;Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;)V

    goto :goto_0

    .line 157
    :cond_0
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_1

    .line 158
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper$5;->this$0:Lcom/synology/dsvideo/LoginHelper;

    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/LoginHelper;->access$700(Lcom/synology/dsvideo/LoginHelper;I)V

    goto :goto_0

    .line 159
    :cond_1
    instance-of v0, p1, Ljavax/net/ssl/SSLException;

    if-eqz v0, :cond_2

    .line 160
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$5;->this$0:Lcom/synology/dsvideo/LoginHelper;

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lcom/synology/dsvideo/LoginHelper;->access$800(Lcom/synology/dsvideo/LoginHelper;I)V

    goto :goto_0

    .line 161
    :cond_2
    instance-of p1, p1, Lcom/synology/dsvideo/exception/ApiNotFoundException;

    if-eqz p1, :cond_3

    .line 162
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$5;->this$0:Lcom/synology/dsvideo/LoginHelper;

    const/4 v0, 0x5

    invoke-static {p1, v0}, Lcom/synology/dsvideo/LoginHelper;->access$800(Lcom/synology/dsvideo/LoginHelper;I)V

    goto :goto_0

    .line 164
    :cond_3
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$5;->this$0:Lcom/synology/dsvideo/LoginHelper;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/synology/dsvideo/LoginHelper;->access$800(Lcom/synology/dsvideo/LoginHelper;I)V

    :goto_0
    return-void
.end method
