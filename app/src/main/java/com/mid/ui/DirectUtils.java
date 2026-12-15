package com.nokia.mid.ui;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

public class DirectUtils {
    public static DirectGraphics getDirectGraphics(final Graphics g) {
        return new DirectGraphicsImpl(g);
    }

    public static Image createImage(byte[] imageData, int imageOffset, int imageLength) {
        return Image.createImage(imageData, imageOffset, imageLength);
    }

    public static Image createImage(int width, int height, int argbColor) {
        Bitmap b = Bitmap.createBitmap(Math.max(1, width), Math.max(1, height), Bitmap.Config.ARGB_8888);
        b.eraseColor(argbColor);
        return new Image(b);
    }

    private static class DirectGraphicsImpl implements DirectGraphics {
        private final Graphics g;
        private int argbColor = 0xFF000000;
        private final Paint p = new Paint();

        DirectGraphicsImpl(Graphics g) {
            this.g = g;
        }

        @Override
        public void setARGBColor(int argbColor) {
            this.argbColor = argbColor;
            g.setColor(argbColor);
        }

        private int mapManipulation(int manip) {
            boolean flipH = (manip & FLIP_HORIZONTAL) != 0;
            boolean flipV = (manip & FLIP_VERTICAL) != 0;
            int rot = manip & 0x1FF;
            if (flipH && flipV) { rot = (rot + 180) % 360; flipH = false; flipV = false; }
            if (flipV) { rot = (rot + 180) % 360; flipH = true; }
            if (!flipH) {
                if (rot == 90) return 6;
                if (rot == 180) return 3;
                if (rot == 270) return 5;
                return 0;
            } else {
                if (rot == 90) return 4;
                if (rot == 180) return 1;
                if (rot == 270) return 7;
                return 2;
            }
        }

        @Override
        public void drawImage(Image img, int x, int y, int anchor, int manipulation) {
            if (img == null) return;
            int t = mapManipulation(manipulation);
            g.drawRegion(img, 0, 0, img.getWidth(), img.getHeight(), t, x, y, anchor);
        }

        @Override
        public void drawPolygon(int[] xPoints, int xOffset, int[] yPoints, int yOffset, int nPoints, int argbColor) {
            if (nPoints < 2) return;
            Canvas c = g.getCanvas();
            if (c == null) return;
            Path path = new Path();
            path.moveTo(xPoints[xOffset] + g.getTranslateX(), yPoints[yOffset] + g.getTranslateY());
            for (int i = 1; i < nPoints; i++) {
                path.lineTo(xPoints[xOffset + i] + g.getTranslateX(), yPoints[yOffset + i] + g.getTranslateY());
            }
            path.close();
            p.setColor(argbColor);
            p.setStyle(Paint.Style.STROKE);
            c.drawPath(path, p);
        }

        @Override
        public void fillPolygon(int[] xPoints, int xOffset, int[] yPoints, int yOffset, int nPoints, int argbColor) {
            if (nPoints < 3) return;
            Canvas c = g.getCanvas();
            if (c == null) return;
            Path path = new Path();
            path.moveTo(xPoints[xOffset] + g.getTranslateX(), yPoints[yOffset] + g.getTranslateY());
            for (int i = 1; i < nPoints; i++) {
                path.lineTo(xPoints[xOffset + i] + g.getTranslateX(), yPoints[yOffset + i] + g.getTranslateY());
            }
            path.close();
            p.setColor(argbColor);
            p.setStyle(Paint.Style.FILL);
            c.drawPath(path, p);
        }

        @Override
        public void drawTriangle(int x1, int y1, int x2, int y2, int x3, int y3, int argbColor) {
            drawPolygon(new int[]{x1, x2, x3}, 0, new int[]{y1, y2, y3}, 0, 3, argbColor);
        }

        @Override
        public void fillTriangle(int x1, int y1, int x2, int y2, int x3, int y3, int argbColor) {
            fillPolygon(new int[]{x1, x2, x3}, 0, new int[]{y1, y2, y3}, 0, 3, argbColor);
        }

        @Override
        public void drawPixels(int[] pixels, boolean transparency, int offset, int scanlength, int x, int y, int width, int height, int manipulation, int format) {
            g.drawRGB(pixels, offset, scanlength, x, y, width, height, transparency);
        }

        @Override
        public void drawPixels(byte[] pixels, byte[] transparencyMask, int offset, int scanlength, int x, int y, int width, int height, int manipulation, int format) {}

        @Override
        public void drawPixels(short[] pixels, boolean transparency, int offset, int scanlength, int x, int y, int width, int height, int manipulation, int format) {
            if (pixels == null || width <= 0 || height <= 0) return;
            int[] argb = new int[width * height];
            for (int r = 0; r < height; r++) {
                for (int col = 0; col < width; col++) {
                    int idx = offset + r * scanlength + col;
                    if (idx < 0 || idx >= pixels.length) continue;
                    int s = pixels[idx] & 0xFFFF;
                    int a, red, green, blue;
                    if (format == TYPE_USHORT_4444_ARGB) {
                        a = ((s >> 12) & 0xF) * 17;
                        red = ((s >> 8) & 0xF) * 17;
                        green = ((s >> 4) & 0xF) * 17;
                        blue = (s & 0xF) * 17;
                    } else {
                        a = 255;
                        red = ((s >> 11) & 0x1F) * 255 / 31;
                        green = ((s >> 5) & 0x3F) * 255 / 63;
                        blue = (s & 0x1F) * 255 / 31;
                    }
                    argb[r * width + col] = (a << 24) | (red << 16) | (green << 8) | blue;
                }
            }
            g.drawRGB(argb, 0, width, x, y, width, height, transparency);
        }

        @Override public void getPixels(int[] pixels, int offset, int scanlength, int x, int y, int width, int height, int format) {}
        @Override public void getPixels(byte[] pixels, byte[] transparencyMask, int offset, int scanlength, int x, int y, int width, int height, int format) {}
        @Override public void getPixels(short[] pixels, int offset, int scanlength, int x, int y, int width, int height, int format) {}
        @Override public int getNativePixelFormat() { return TYPE_INT_8888_ARGB; }
        @Override public int getAlphaComponent() { return (argbColor >> 24) & 0xFF; }
    }
}
