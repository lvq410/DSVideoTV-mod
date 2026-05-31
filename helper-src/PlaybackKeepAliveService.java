package com.synology.dsvideo;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.IBinder;

/**
 * 前台服务：外部播放器播放期间保持 DS Video 进程存活，防止系统因内存压力杀掉后台进程。
 * 启动时机：openThirdPartyPlayer() 中 startActivityForResult 之前
 * 停止时机：onActivityResult() 返回后 / Activity onDestroy 安全网
 */
public class PlaybackKeepAliveService extends Service {

    private static final String CHANNEL_ID = "playback_keepalive";
    private static final int NOTIFICATION_ID = 1001;

    /**
     * 启动保活服务
     */
    public static void start(Context context) {
        try {
            Intent intent = new Intent(context, PlaybackKeepAliveService.class);
            if (Build.VERSION.SDK_INT >= 26) {
                context.startForegroundService(intent);
            } else {
                context.startService(intent);
            }
        } catch (Exception e) {
            // 忽略启动失败（不影响播放功能）
        }
    }

    /**
     * 停止保活服务
     */
    public static void stop(Context context) {
        try {
            context.stopService(new Intent(context, PlaybackKeepAliveService.class));
        } catch (Exception e) {
            // 忽略
        }
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        // API 26+ 需要 NotificationChannel
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel channel = new NotificationChannel(
                    CHANNEL_ID,
                    "播放保活",
                    NotificationManager.IMPORTANCE_LOW);
            channel.setDescription("外部播放器播放期间保持应用存活");
            NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
            if (nm != null) {
                nm.createNotificationChannel(channel);
            }
        }

        Notification notification;
        if (Build.VERSION.SDK_INT >= 26) {
            notification = new Notification.Builder(this, CHANNEL_ID)
                    .setSmallIcon(android.R.drawable.ic_media_play)
                    .setContentTitle("DS Video")
                    .setContentText("正在使用外部播放器")
                    .build();
        } else {
            notification = new Notification.Builder(this)
                    .setSmallIcon(android.R.drawable.ic_media_play)
                    .setContentTitle("DS Video")
                    .setContentText("正在使用外部播放器")
                    .setPriority(Notification.PRIORITY_LOW)
                    .build();
        }

        startForeground(NOTIFICATION_ID, notification);
        return START_NOT_STICKY;
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }
}
