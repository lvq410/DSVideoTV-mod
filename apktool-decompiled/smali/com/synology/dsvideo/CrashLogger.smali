.class public Lcom/synology/dsvideo/CrashLogger;
.super Ljava/lang/Object;
.source "CrashLogger.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;

# [MOD] 未捕获异常日志持久化
# 写入 app 外部存储 /sdcard/Android/data/com.synology.dsvideo/files/crash_log.txt

# instance fields
.field private mDefaultHandler:Ljava/lang/Thread$UncaughtExceptionHandler;
.field private mLogFile:Ljava/io/File;

# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    # 保存原始 handler
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    move-result-object v0
    iput-object v0, p0, Lcom/synology/dsvideo/CrashLogger;->mDefaultHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    # 预先创建日志文件路径
    const/4 v0, 0x0
    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    if-eqz v0, :cond_skip

    # 确保目录存在
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance v1, Ljava/io/File;
    const-string p1, "crash_log.txt"
    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    iput-object v1, p0, Lcom/synology/dsvideo/CrashLogger;->mLogFile:Ljava/io/File;

    :cond_skip
    # 设置自己为默认 handler
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4

    # 写入日志文件
    :try_start_0
    iget-object v0, p0, Lcom/synology/dsvideo/CrashLogger;->mLogFile:Ljava/io/File;
    if-eqz v0, :cond_skip_write

    # 检查日志开关
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isCrashLogEnabled()Z
    move-result v1
    if-eqz v1, :cond_skip_write

    # FileWriter(File file, boolean append)
    new-instance v1, Ljava/io/FileWriter;
    const/4 v2, 0x1
    invoke-direct {v1, v0, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    # PrintWriter(Writer out)
    new-instance v0, Ljava/io/PrintWriter;
    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    # 写分隔线
    const-string v2, "\n====== CRASH ======"
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    # 写时间
    new-instance v2, Ljava/util/Date;
    invoke-direct {v2}, Ljava/util/Date;-><init>()V
    invoke-virtual {v2}, Ljava/util/Date;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    # 写线程名
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Thread: "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    # 写异常堆栈
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    # 关闭
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :cond_skip_write

    :catch_0
    move-exception v0

    :cond_skip_write
    # 调用原始 handler
    iget-object v0, p0, Lcom/synology/dsvideo/CrashLogger;->mDefaultHandler:Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v0, :cond_done
    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_done
    return-void
.end method
