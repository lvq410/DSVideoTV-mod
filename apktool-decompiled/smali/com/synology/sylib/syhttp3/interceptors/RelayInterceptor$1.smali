.class Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor$1;
.super Ljava/lang/Object;
.source "RelayInterceptor.java"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->verifyCertificate(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor$1;->this$0:Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
