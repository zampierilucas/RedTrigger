package com.redtrigger;

import com.redtrigger.ITriggerCallback;

interface IInputService {
    /** Detect SAR input device paths. Returns comma-separated list. */
    String detectDevices() = 1;

    /** Start reading events and calling back. */
    void startReading(ITriggerCallback callback) = 2;

    /** Stop reading. */
    void stopReading() = 3;

    /** Enable/disable key injection (remap F7/F8 to gamepad buttons). */
    void setInjectionEnabled(boolean enabled) = 4;

    /** Grant a runtime permission to the app (runs as shell uid). */
    void grantPermission(String permission) = 5;

    /** Destroy the service. Shizuku calls this transaction id when it removes the service. */
    void destroy() = 16777114;
}
