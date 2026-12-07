/*
 * SPDX-FileCopyrightText: The OuroborOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

package org.ouroboros.center;

import android.os.Build;
import android.os.SystemProperties;

/** Reads the ro.ouro.* properties set by vendor/ouroboros/config/version.mk. */
public final class RomInfo {
    private RomInfo() {}

    public static String version() {
        return SystemProperties.get("ro.ouro.display.version", "?");
    }

    public static String buildType() {
        return SystemProperties.get("ro.ouro.build.type", "UNOFFICIAL");
    }

    public static String maintainer() {
        return SystemProperties.get("ro.ouro.maintainer", "-");
    }

    public static String device() {
        return Build.MODEL + " (" + Build.DEVICE + ")";
    }

    public static String android() {
        return Build.VERSION.RELEASE + " · " + Build.VERSION.SECURITY_PATCH;
    }
}
