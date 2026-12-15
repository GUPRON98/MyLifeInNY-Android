package javax.microedition.lcdui;

import android.graphics.Bitmap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public abstract class Canvas extends Displayable {
    public static final int UP = 1;
    public static final int DOWN = 6;
    public static final int LEFT = 2;
    public static final int RIGHT = 5;
    public static final int FIRE = 8;
    public static final int GAME_A = 9;
    public static final int GAME_B = 10;
    public static final int GAME_C = 11;
    public static final int GAME_D = 12;

    public static final int KEY_NUM0 = 48;
    public static final int KEY_NUM1 = 49;
    public static final int KEY_NUM2 = 50;
    public static final int KEY_NUM3 = 51;
    public static final int KEY_NUM4 = 52;
    public static final int KEY_NUM5 = 53;
    public static final int KEY_NUM6 = 54;
    public static final int KEY_NUM7 = 55;
    public static final int KEY_NUM8 = 56;
    public static final int KEY_NUM9 = 57;
    public static final int KEY_STAR = 42;
    public static final int KEY_POUND = 35;

    public static final int NATIVE_WIDTH = 480;
    public static final int NATIVE_HEIGHT = 800;

    public interface SurfacePresenter {
        void onFrameReady(Bitmap frameBitmap);
    }

    public static volatile Canvas currentInstance;
    public static volatile SurfacePresenter presenter;
    public static volatile Bitmap screenBitmap;
    public static final Object renderLock = new Object();
    public static volatile Runnable pendingGameThreadAction = null;

    private Bitmap backBitmap;
    private android.graphics.Canvas frontCanvas;
    private Graphics bufferGraphics;
    private final Object paintLock = new Object();
    private volatile boolean repaintRequested = false;
    private static final ExecutorService repaintExecutor = Executors.newSingleThreadExecutor();

    protected Canvas() {
        currentInstance = this;
        backBitmap = Bitmap.createBitmap(NATIVE_WIDTH, NATIVE_HEIGHT, Bitmap.Config.RGB_565);
        backBitmap.eraseColor(0xFF000000);
        screenBitmap = Bitmap.createBitmap(NATIVE_WIDTH, NATIVE_HEIGHT, Bitmap.Config.RGB_565);
        screenBitmap.eraseColor(0xFF000000);
        frontCanvas = new android.graphics.Canvas(screenBitmap);
        bufferGraphics = new Graphics(backBitmap);
    }

    public int getWidth() { return NATIVE_WIDTH; }
    public int getHeight() { return NATIVE_HEIGHT; }
    public boolean isDoubleBuffered() { return true; }
    public boolean hasPointerEvents() { return true; }
    public boolean hasPointerMotionEvents() { return true; }
    public boolean hasRepeatEvents() { return true; }
    public void setFullScreenMode(boolean mode) {}

    public void repaint() {
        repaintRequested = true;
    }

    public void repaint(int x, int y, int width, int height) {
        repaintRequested = true;
    }

    public void serviceRepaints() {
        Runnable act = pendingGameThreadAction;
        if (act != null) {
            pendingGameThreadAction = null;
            try { act.run(); } catch (Throwable t) { t.printStackTrace(); }
        }
        boolean painted = false;
        synchronized (paintLock) {
            if (!repaintRequested) return;
            repaintRequested = false;
            if (backBitmap != null && bufferGraphics != null && frontCanvas != null) {
                bufferGraphics.reset(NATIVE_WIDTH, NATIVE_HEIGHT);
                try {
                    paint(bufferGraphics);
                } catch (Throwable t) {
                    t.printStackTrace();
                }
                synchronized (renderLock) {
                    if (screenBitmap != null && backBitmap != null) {
                        frontCanvas.drawBitmap(backBitmap, 0, 0, null);
                    }
                }
                painted = true;
            }
        }
        if (painted) {
            SurfacePresenter p = presenter;
            if (p != null) {
                p.onFrameReady(screenBitmap);
            }
        }
    }

    public void forceInitialPaint() {
        repaintRequested = true;
        repaintExecutor.execute(new Runnable() {
            @Override
            public void run() {
                serviceRepaints();
            }
        });
    }

    protected abstract void paint(Graphics g);

    protected void keyPressed(int keyCode) {}
    protected void keyReleased(int keyCode) {}
    protected void keyRepeated(int keyCode) {}

    protected void pointerPressed(int x, int y) {}
    protected void pointerReleased(int x, int y) {}
    protected void pointerDragged(int x, int y) {}

    protected void showNotify() {}
    protected void hideNotify() {}
    protected void sizeChanged(int w, int h) {}

    public void dispatchKeyPressed(int keyCode) { keyPressed(keyCode); }
    public void dispatchKeyReleased(int keyCode) { keyReleased(keyCode); }
    public void dispatchPointerPressed(int x, int y) { pointerPressed(x, y); }
    public void dispatchPointerDragged(int x, int y) { pointerDragged(x, y); }
    public void dispatchPointerReleased(int x, int y) { pointerReleased(x, y); }
    public void dispatchShowNotify() { showNotify(); }
    public void dispatchHideNotify() { hideNotify(); }
    public void dispatchSizeChanged(int w, int h) { sizeChanged(w, h); }

    public int getGameAction(int keyCode) {
        switch (keyCode) {
            case -1: case KEY_NUM2: return UP;
            case -2: case KEY_NUM8: return DOWN;
            case -3: case KEY_NUM4: return LEFT;
            case -4: case KEY_NUM6: return RIGHT;
            case -5: case KEY_NUM5: return FIRE;
            case KEY_NUM1: return GAME_A;
            case KEY_NUM3: return GAME_B;
            case KEY_NUM7: return GAME_C;
            case KEY_NUM9: return GAME_D;
            default: return 0;
        }
    }

    public int getKeyCode(int gameAction) {
        switch (gameAction) {
            case UP: return -1;
            case DOWN: return -2;
            case LEFT: return -3;
            case RIGHT: return -4;
            case FIRE: return -5;
            case GAME_A: return KEY_NUM1;
            case GAME_B: return KEY_NUM3;
            case GAME_C: return KEY_NUM7;
            case GAME_D: return KEY_NUM9;
            default: return 0;
        }
    }

    public String getKeyName(int keyCode) {
        return String.valueOf(keyCode);
    }
}
