package com.synology.dsvideo;

import com.synology.dsvideo.model.VideoItem;
import com.synology.dsvideo.model.VideoItems;
import com.synology.dsvideo.model.vo.Library;
import com.synology.dsvideo.net.WebApiConnectionManager;

import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

public class LibraryWatchTimeHelper {

    public static long getLastWatchedTime(WebApiConnectionManager cm, Library lib) {
        try {
            VideoItems items = cm.getVideoList(lib, "recently_watched", 0, 1);
            List<VideoItem> list = items.getItems();
            if (list == null || list.isEmpty()) {
                return 0;
            }

            VideoItem first = list.get(0);
            long lastWatched = first.getLastWatched();

            if (lastWatched > 0) {
                return lastWatched;
            }

            String type = lib.getVideoType();
            if ("tvshow".equals(type)) {
                String tvshowId = first.getId();
                String libraryId = lib.getId();
                try {
                    VideoItems episodes = cm.getTVShowEpisodes(libraryId, tvshowId);
                    List<VideoItem> epList = episodes.getItems();
                    if (epList != null) {
                        long maxLw = 0;
                        for (VideoItem ep : epList) {
                            long lw = ep.getLastWatched();
                            if (lw > maxLw) {
                                maxLw = lw;
                            }
                        }
                        return maxLw;
                    }
                } catch (Exception e) {
                }
            }

            return 0;
        } catch (Exception e) {
            return 0;
        }
    }

    /**
     * 并行获取所有库的 last_watched，然后按降序排序库列表
     */
    public static void sortLibrariesByLastWatched(final WebApiConnectionManager cm, List<Library> libraries) {
        final Map<Library, Long> watchTimeMap = new HashMap<>();
        int size = libraries.size();
        ExecutorService executor = Executors.newFixedThreadPool(size);

        try {
            // 并行提交所有查询
            final Map<Library, Future<Long>> futures = new HashMap<>();
            for (final Library lib : libraries) {
                Future<Long> future = executor.submit(new Callable<Long>() {
                    public Long call() {
                        return getLastWatchedTime(cm, lib);
                    }
                });
                futures.put(lib, future);
            }

            // 收集结果
            for (Map.Entry<Library, Future<Long>> entry : futures.entrySet()) {
                try {
                    watchTimeMap.put(entry.getKey(), entry.getValue().get());
                } catch (Exception e) {
                    watchTimeMap.put(entry.getKey(), 0L);
                }
            }
        } finally {
            executor.shutdown();
        }

        // 按 last_watched 降序排序
        Collections.sort(libraries, new Comparator<Library>() {
            public int compare(Library a, Library b) {
                Long la = watchTimeMap.get(a);
                Long lb = watchTimeMap.get(b);
                if (la == null) la = 0L;
                if (lb == null) lb = 0L;
                return lb.compareTo(la);
            }
        });
    }
}
