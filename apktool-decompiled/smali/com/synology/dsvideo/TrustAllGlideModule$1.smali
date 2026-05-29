.class Lcom/synology/dsvideo/TrustAllGlideModule$1;
.super Ljava/lang/Object;
.source "TrustAllGlideModule.java"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/TrustAllGlideModule;->registerComponents(Landroid/content/Context;Lcom/bumptech/glide/Glide;Lcom/bumptech/glide/Registry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/TrustAllGlideModule;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/TrustAllGlideModule;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/synology/dsvideo/TrustAllGlideModule$1;->this$0:Lcom/synology/dsvideo/TrustAllGlideModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
