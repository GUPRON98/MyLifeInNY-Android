package com.gameloft.mylifeinny;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Toast;

import java.io.File;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import javax.microedition.lcdui.ResourceLoader;
import javax.microedition.media.PlayerImpl;
import javax.microedition.midlet.MIDlet;

public class MainActivity extends Activity {
    private static final String TAG = "MyLifeInNY";
    private static final String PREFS_NAME = "WOTT_PREFS";

    private GameView gameView;
    private MIDlet midlet;
    private boolean audioMuted = false;
    private int displayMode = 1; // 1 = Fullscreen Stretch, 0 = Fit Aspect (800x480)

    // My Life in New York Cheats
    private volatile boolean infiniteMoneyEnabled = false;
    private volatile boolean infiniteNeedsEnabled = false;
    private volatile boolean cheatLoopRunning = true;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        SharedPreferences sp = getSharedPreferences(PREFS_NAME, MODE_PRIVATE);
        displayMode = sp.getInt("display_mode", 1);
        audioMuted = sp.getBoolean("audio_muted", false);
        PlayerImpl.globalMuted = audioMuted;

        setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN,
                WindowManager.LayoutParams.FLAG_FULLSCREEN);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            getWindow().getAttributes().layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
        }
        hideSystemUI();

        ResourceLoader.appContext = getApplicationContext();
        System.setProperty("microedition.locale", "en-US");
        System.setProperty("microedition.platform", "SamsungS8000");

        try {
            File rmsDir = new File(getFilesDir(), "rms");
            rmsDir.mkdirs();
        } catch (Exception ignored) {}

        MIDlet.onDestroyCallback = new Runnable() {
            @Override
            public void run() {
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        finish();
                    }
                });
            }
        };

        gameView = new GameView(this);
        setContentView(gameView);

        new Thread(new Runnable() {
            @Override
            public void run() {
                while (cheatLoopRunning) {
                    try {
                        if (infiniteMoneyEnabled || infiniteNeedsEnabled) {
                            applyActiveCheats();
                        }
                        Thread.sleep(120);
                    } catch (Throwable ignored) {}
                }
            }
        }, "WOTTCheatThread").start();

        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(120);
                    Log.i(TAG, "Starting MIDlet GloftTITA...");
                    Class<?> cls = Class.forName("GloftNYLF");
                    midlet = (MIDlet) cls.getDeclaredConstructor().newInstance();
                    Method startApp = cls.getDeclaredMethod("startApp");
                    startApp.setAccessible(true);
                    startApp.invoke(midlet);
                    Log.i(TAG, "MIDlet GloftTITA started successfully!");
                } catch (Throwable t) {
                    Log.e(TAG, "Error starting MIDlet GloftTITA", t);
                }
            }
        }, "MidletBootThread").start();
    }

    private static Field findField(Class<?> cls, String name, Class<?> type) {
        for (Field f : cls.getDeclaredFields()) {
            if (name.equals(f.getName()) && f.getType() == type) {
                f.setAccessible(true);
                return f;
            }
        }
        return null;
    }

    private static Field findFieldByTypeName(Class<?> cls, String name, String typeName) {
        for (Field f : cls.getDeclaredFields()) {
            if (name.equals(f.getName()) && typeName.equals(f.getType().getName())) {
                f.setAccessible(true);
                return f;
            }
        }
        return null;
    }

    private void setMaxMoney() {
        try {
            Class<?> aCls = Class.forName("a");
            Field fMoney = findField(aCls, "iR", int.class);
            if (fMoney != null) {
                fMoney.setInt(null, 99999);
            }
        } catch (Throwable ignored) {}
    }

    private void setMaxNeedsAndMood() {
        try {
            Class<?> aCls = Class.forName("a");
            Field fState = findField(aCls, "e", byte[].class);
            if (fState != null) {
                byte[] state = (byte[]) fState.get(null);
                if (state != null && state.length > 0x2a) {
                    state[0x27] = 0;
                    state[0x28] = 0;
                    state[0x2a] = 0;
                    state[0x29] = 100;
                }
            }
        } catch (Throwable ignored) {}
    }

    private void applyActiveCheats() {
        if (infiniteMoneyEnabled) {
            setMaxMoney();
        }
        if (infiniteNeedsEnabled) {
            setMaxNeedsAndMood();
        }
    }

    public void showCheatDialog() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                String[] cheats = new String[]{
                        (infiniteMoneyEnabled ? "✅ " : "⬜ ") + "Infinite Money ($99,999)",
                        (infiniteNeedsEnabled ? "✅ " : "⬜ ") + "Kebutuhan & Mood Penuh (100%)",
                        "💰 Isi Uang Sekarang ($99,999)",
                        "🔄 Restart Game"
                };

                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this, AlertDialog.THEME_DEVICE_DEFAULT_DARK);
                builder.setTitle("⚡ CHEAT MY LIFE IN NEW YORK");
                builder.setItems(cheats, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            infiniteMoneyEnabled = !infiniteMoneyEnabled;
                            if (infiniteMoneyEnabled) setMaxMoney();
                            Toast.makeText(MainActivity.this,
                                    infiniteMoneyEnabled ? "Infinite Money: AKTIF" : "Infinite Money: MATI",
                                    Toast.LENGTH_SHORT).show();
                        } else if (which == 1) {
                            infiniteNeedsEnabled = !infiniteNeedsEnabled;
                            if (infiniteNeedsEnabled) setMaxNeedsAndMood();
                            Toast.makeText(MainActivity.this,
                                    infiniteNeedsEnabled ? "Kebutuhan & Mood Penuh: AKTIF" : "Kebutuhan & Mood Penuh: MATI",
                                    Toast.LENGTH_SHORT).show();
                        } else if (which == 2) {
                            setMaxMoney();
                            Toast.makeText(MainActivity.this, "Uang diisi ke $99,999!", Toast.LENGTH_SHORT).show();
                        } else if (which == 3) {
                            recreate();
                        }
                        hideSystemUI();
                    }
                });
                builder.setNegativeButton("Tutup", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        dialog.dismiss();
                        hideSystemUI();
                    }
                });
                builder.show();
            }
        });
    }

    public void showMenuDialog() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                String[] options = new String[]{
                        "📐 Mode Layar: " + (displayMode == 1 ? "Layar Penuh (Stretch)" : "Aspek Asli (800x480)"),
                        "🔊 Audio: " + (audioMuted ? "Mati (Muted)" : "Aktif"),
                        "🚪 Keluar Game"
                };

                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this, AlertDialog.THEME_DEVICE_DEFAULT_DARK);
                builder.setTitle("⚔️ My Life in New York");
                builder.setItems(options, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        switch (which) {
                            case 0:
                                displayMode = (displayMode + 1) % 2;
                                getSharedPreferences(PREFS_NAME, MODE_PRIVATE).edit()
                                        .putInt("display_mode", displayMode).apply();
                                if (gameView != null) gameView.setDisplayMode(displayMode);
                                Toast.makeText(MainActivity.this,
                                        displayMode == 1 ? "Layar Penuh (Stretch)" : "Aspek Asli (800x480)",
                                        Toast.LENGTH_SHORT).show();
                                break;
                            case 1:
                                audioMuted = !audioMuted;
                                PlayerImpl.globalMuted = audioMuted;
                                getSharedPreferences(PREFS_NAME, MODE_PRIVATE).edit()
                                        .putBoolean("audio_muted", audioMuted).apply();
                                Toast.makeText(MainActivity.this, audioMuted ? "Audio Mati" : "Audio Aktif", Toast.LENGTH_SHORT).show();
                                break;
                            case 2:
                                finish();
                                android.os.Process.killProcess(android.os.Process.myPid());
                                break;
                        }
                        hideSystemUI();
                    }
                });
                builder.setNegativeButton("Tutup", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        dialog.dismiss();
                        hideSystemUI();
                    }
                });
                builder.show();
            }
        });
    }

    private void hideSystemUI() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
            getWindow().getDecorView().setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                            | View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_FULLSCREEN);
        }
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) hideSystemUI();
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (javax.microedition.lcdui.Canvas.currentInstance != null) {
            try { javax.microedition.lcdui.Canvas.currentInstance.dispatchHideNotify(); } catch (Throwable ignored) {}
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        hideSystemUI();
        if (javax.microedition.lcdui.Canvas.currentInstance != null) {
            try { javax.microedition.lcdui.Canvas.currentInstance.dispatchShowNotify(); } catch (Throwable ignored) {}
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        cheatLoopRunning = false;
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == KeyEvent.KEYCODE_BACK) {
            showMenuDialog();
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    public static class GameView extends SurfaceView implements SurfaceHolder.Callback, javax.microedition.lcdui.Canvas.SurfacePresenter {
        private final MainActivity activity;
        private final SurfaceHolder holder;
        private volatile boolean surfaceReady = false;
        private final Object surfaceLock = new Object();
        private int displayMode = 1;

        private final Paint bgPaint = new Paint();
        private final Paint bitmapPaint = new Paint(Paint.FILTER_BITMAP_FLAG);
        private final Paint opsiBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint cheatBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint opsiRimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint opsiTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final RectF rectGame = new RectF();
        private final RectF rectOpsi = new RectF();
        private final RectF rectCheat = new RectF();
        private final Rect srcRect = new Rect();

        public GameView(MainActivity activity) {
            super(activity);
            this.activity = activity;
            this.holder = getHolder();
            this.holder.addCallback(this);
            this.displayMode = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE).getInt("display_mode", 1);

            bgPaint.setColor(0xFF0A0705);
            opsiRimPaint.setStyle(Paint.Style.STROKE);
            opsiRimPaint.setColor(0xFFF59E0B);
            opsiRimPaint.setStrokeWidth(2f);
            opsiTextPaint.setColor(0xFFFFFFFF);
            opsiTextPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            opsiTextPaint.setTextAlign(Paint.Align.CENTER);
        }

        public void setDisplayMode(int mode) {
            this.displayMode = mode;
            if (getWidth() > 0 && getHeight() > 0) layoutScreen(getWidth(), getHeight());
            presentFrame(javax.microedition.lcdui.Canvas.screenBitmap);
        }

        private void layoutScreen(int w, int h) {
            final float baseW = 800f;
            final float baseH = 480f;
            if (displayMode == 1) {
                rectGame.set(0, 0, w, h);
            } else {
                float scale = Math.min(w / baseW, h / baseH);
                float gw = baseW * scale, gh = baseH * scale;
                rectGame.set((w - gw) / 2f, (h - gh) / 2f, (w + gw) / 2f, (h + gh) / 2f);
            }
            float d = getResources().getDisplayMetrics().density;
            float bw = 78f * d, bh = 28f * d, pad = 10f * d;
            rectOpsi.set(w - bw - pad, pad, w - pad, pad + bh);
            rectCheat.set(rectOpsi.left - bw - pad, pad, rectOpsi.left - pad, pad + bh);
            opsiBgPaint.setShader(new LinearGradient(rectOpsi.left, rectOpsi.top, rectOpsi.left, rectOpsi.bottom,
                    0xCC78350F, 0xCC1C1917, Shader.TileMode.CLAMP));
            cheatBgPaint.setShader(new LinearGradient(rectCheat.left, rectCheat.top, rectCheat.left, rectCheat.bottom,
                    0xCCD97706, 0xCC78350F, Shader.TileMode.CLAMP));
            opsiTextPaint.setTextSize(11f * d);
        }

        @Override
        public void surfaceCreated(SurfaceHolder holder) {
            layoutScreen(getWidth(), getHeight());
            surfaceReady = true;
            javax.microedition.lcdui.Canvas.presenter = this;
            presentFrame(javax.microedition.lcdui.Canvas.screenBitmap);
        }

        @Override
        public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
            layoutScreen(width, height);
            presentFrame(javax.microedition.lcdui.Canvas.screenBitmap);
        }

        @Override
        public void surfaceDestroyed(SurfaceHolder holder) {
            synchronized (surfaceLock) {
                surfaceReady = false;
                if (javax.microedition.lcdui.Canvas.presenter == this) {
                    javax.microedition.lcdui.Canvas.presenter = null;
                }
            }
        }

        @Override
        public void onFrameReady(Bitmap frameBitmap) {
            presentFrame(frameBitmap);
        }

        private void presentFrame(Bitmap bmp) {
            if (!surfaceReady) return;
            synchronized (surfaceLock) {
                Canvas c = null;
                try {
                    c = holder.lockCanvas();
                    if (c != null) {
                        if (displayMode == 0) {
                            c.drawRect(0, 0, getWidth(), getHeight(), bgPaint);
                        }
                        if (bmp != null) {
                            synchronized (javax.microedition.lcdui.Canvas.renderLock) {
                                srcRect.set(0, 0, bmp.getWidth(), bmp.getHeight());
                                c.save();
                                c.rotate(-90f, rectGame.centerX(), rectGame.centerY());
                                float halfW = rectGame.height() / 2f;
                                float halfH = rectGame.width() / 2f;
                                RectF rotDst = new RectF(
                                        rectGame.centerX() - halfW,
                                        rectGame.centerY() - halfH,
                                        rectGame.centerX() + halfW,
                                        rectGame.centerY() + halfH);
                                c.drawBitmap(bmp, srcRect, rotDst, bitmapPaint);
                                c.restore();
                            }
                        }
                        float r = rectOpsi.height() * 0.45f;
                        Paint.FontMetrics fm = opsiTextPaint.getFontMetrics();
                        float ty = rectOpsi.centerY() - (fm.ascent + fm.descent) / 2f;
                        c.drawRoundRect(rectCheat, r, r, cheatBgPaint);
                        c.drawRoundRect(rectCheat, r, r, opsiRimPaint);
                        c.drawText("⚡ CHEAT", rectCheat.centerX(), ty, opsiTextPaint);
                        c.drawRoundRect(rectOpsi, r, r, opsiBgPaint);
                        c.drawRoundRect(rectOpsi, r, r, opsiRimPaint);
                        c.drawText("⚙ OPSI", rectOpsi.centerX(), ty, opsiTextPaint);
                    }
                } catch (Throwable ignored) {
                } finally {
                    if (c != null) {
                        try { holder.unlockCanvasAndPost(c); } catch (Throwable ignored) {}
                    }
                }
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            int action = event.getActionMasked();
            float tx = event.getX(), ty = event.getY();

            if (tx >= rectCheat.left - 8f && tx <= rectCheat.right + 8f &&
                ty >= rectCheat.top - 8f && ty <= rectCheat.bottom + 8f) {
                if (action == MotionEvent.ACTION_DOWN) activity.showCheatDialog();
                return true;
            }

            if (tx >= rectOpsi.left - 8f && tx <= rectOpsi.right + 8f &&
                ty >= rectOpsi.top - 8f && ty <= rectOpsi.bottom + 8f) {
                if (action == MotionEvent.ACTION_DOWN) activity.showMenuDialog();
                return true;
            }

            javax.microedition.lcdui.Canvas gameCanvas = javax.microedition.lcdui.Canvas.currentInstance;
            if (gameCanvas == null || rectGame.width() <= 0 || rectGame.height() <= 0) return true;

            float u = (tx - rectGame.left) / rectGame.width();
            float v = (ty - rectGame.top) / rectGame.height();
            int gx = Math.round((1f - v) * 480f);
            int gy = Math.round(u * 800f);
            if (gx < 0) gx = 0; else if (gx > 479) gx = 479;
            if (gy < 0) gy = 0; else if (gy > 799) gy = 799;

            if (action == MotionEvent.ACTION_DOWN) {
                gameCanvas.dispatchPointerPressed(gx, gy);
            } else if (action == MotionEvent.ACTION_MOVE) {
                gameCanvas.dispatchPointerDragged(gx, gy);
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                gameCanvas.dispatchPointerReleased(gx, gy);
            }
            return true;
        }
    }
}
