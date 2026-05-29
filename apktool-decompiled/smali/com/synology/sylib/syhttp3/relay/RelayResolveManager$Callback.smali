.class interface abstract Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;
.super Ljava/lang/Object;
.source "RelayResolveManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Callback"
.end annotation


# virtual methods
.method public abstract onConnectFail(Ljava/io/IOException;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
.end method

.method public abstract onConnectivityChanged(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
.end method

.method public abstract onPunchTimeout(Ljava/lang/String;Ljava/lang/String;I)V
.end method
