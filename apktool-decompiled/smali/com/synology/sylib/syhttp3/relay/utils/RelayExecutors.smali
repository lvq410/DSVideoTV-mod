.class public Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors;
.super Ljava/lang/Object;
.source "RelayExecutors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors$DefaultThreadFactory;
    }
.end annotation


# static fields
.field private static final sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors;->sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newAsyncTaskExecutor(Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;
    .locals 9

    .line 17
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    add-int/lit8 v2, v0, 0x1

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v3, v0, 0x1

    .line 22
    new-instance v8, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors$DefaultThreadFactory;

    invoke-direct {v8, p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors$DefaultThreadFactory;-><init>(Ljava/lang/String;)V

    .line 27
    new-instance p0, Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v4, 0x1

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v7, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors;->sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    return-object p0
.end method

.method public static newFixedThreadPool(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;
    .locals 8

    .line 32
    new-instance v7, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors$DefaultThreadFactory;

    invoke-direct {v7, p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors$DefaultThreadFactory;-><init>(Ljava/lang/String;)V

    .line 34
    new-instance p0, Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v3, 0x0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    move-object v0, p0

    move v1, p1

    move v2, p1

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    return-object p0
.end method
