/* SPDX-License-Identifier: GPL-3.0-or-later
 * Copyright (C) 2026 Ayuless contributors */
package org.ayuless.settings;

import static org.telegram.messenger.AndroidUtilities.dp;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.view.View;
import androidx.core.content.ContextCompat;
import org.telegram.messenger.R;
import org.telegram.ui.ActionBar.Theme;
import org.telegram.ui.SettingsActivity;

/** Scales the actual Telegram Settings tile, preserving its glyph and proportions. */
final class AyulessHeaderLogo extends View implements Theme.Colorable {
    private final Theme.ResourcesProvider resources;
    private final SettingsActivity.SettingCell.Background background = new SettingsActivity.SettingCell.Background();
    private final Drawable glyph;

    AyulessHeaderLogo(Context context, Theme.ResourcesProvider resources) {
        super(context);
        this.resources = resources;
        glyph = ContextCompat.getDrawable(context, R.drawable.ayuless_settings_entry).mutate();
        background.setColor(0xFF251D41, 0xFF251D41);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        updateColors();
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        updateColors();
    }

    @Override public void updateColors() {
        background.setDrawBorder(resources != null ? resources.isDark() : Theme.isCurrentThemeDark());
        invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float size = Math.min(getWidth(), getHeight()) * 0.84f;
        if (size <= 0) return;
        int save = canvas.save();
        canvas.translate((getWidth() - size) / 2f, (getHeight() - size) / 2f);
        canvas.scale(size / dp(28), size / dp(28));
        background.setBounds(0, 0, dp(28), dp(28));
        background.draw(canvas);
        glyph.setBounds(dp(2), dp(2), dp(26), dp(26));
        glyph.draw(canvas);
        canvas.restoreToCount(save);
    }
}
