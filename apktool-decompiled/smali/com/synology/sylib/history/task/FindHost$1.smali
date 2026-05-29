.class Lcom/synology/sylib/history/task/FindHost$1;
.super Lcom/synology/sylib/history/task/AbstractThreadWork;
.source "FindHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/task/FindHost;->preWork()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/history/task/FindHost;


# direct methods
.method constructor <init>(Lcom/synology/sylib/history/task/FindHost;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/synology/sylib/history/task/FindHost$1;->this$0:Lcom/synology/sylib/history/task/FindHost;

    invoke-direct {p0}, Lcom/synology/sylib/history/task/AbstractThreadWork;-><init>()V

    return-void
.end method


# virtual methods
.method public onWorking()V
    .locals 4

    .line 42
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/history/task/FindHost$1;->this$0:Lcom/synology/sylib/history/task/FindHost;

    new-instance v1, Ljava/net/DatagramSocket;

    const/16 v2, 0x270f

    invoke-direct {v1, v2}, Ljava/net/DatagramSocket;-><init>(I)V

    iput-object v1, v0, Lcom/synology/sylib/history/task/FindHost;->socketServer:Ljava/net/DatagramSocket;

    :goto_0
    const/16 v0, 0x1b18

    new-array v1, v0, [B

    .line 47
    new-instance v2, Ljava/net/DatagramPacket;

    invoke-direct {v2, v1, v0}, Ljava/net/DatagramPacket;-><init>([BI)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    :try_start_1
    new-instance v0, Lcom/synology/sylib/history/task/NASInfo;

    invoke-direct {v0}, Lcom/synology/sylib/history/task/NASInfo;-><init>()V

    .line 52
    iget-object v1, p0, Lcom/synology/sylib/history/task/FindHost$1;->this$0:Lcom/synology/sylib/history/task/FindHost;

    iget-object v1, v1, Lcom/synology/sylib/history/task/FindHost;->socketServer:Ljava/net/DatagramSocket;

    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 54
    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v1

    .line 55
    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getLength()I

    move-result v2

    .line 54
    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readData([BI)V

    .line 56
    new-instance v1, Ljava/lang/String;

    iget-object v2, v0, Lcom/synology/sylib/history/task/NASInfo;->szMac:[B

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 57
    iget-object v2, p0, Lcom/synology/sylib/history/task/FindHost$1;->this$0:Lcom/synology/sylib/history/task/FindHost;

    invoke-static {v2}, Lcom/synology/sylib/history/task/FindHost;->access$000(Lcom/synology/sylib/history/task/FindHost;)Ljava/util/Map;

    move-result-object v2

    monitor-enter v2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 58
    :try_start_2
    iget-object v3, p0, Lcom/synology/sylib/history/task/FindHost$1;->this$0:Lcom/synology/sylib/history/task/FindHost;

    invoke-static {v3}, Lcom/synology/sylib/history/task/FindHost;->access$000(Lcom/synology/sylib/history/task/FindHost;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 59
    iget-object v3, p0, Lcom/synology/sylib/history/task/FindHost$1;->this$0:Lcom/synology/sylib/history/task/FindHost;

    invoke-static {v3}, Lcom/synology/sylib/history/task/FindHost;->access$000(Lcom/synology/sylib/history/task/FindHost;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    :cond_0
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/net/SocketException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v0

    .line 71
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 69
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception v0

    .line 67
    invoke-virtual {v0}, Ljava/net/SocketException;->printStackTrace()V

    :catch_3
    :goto_1
    return-void
.end method
