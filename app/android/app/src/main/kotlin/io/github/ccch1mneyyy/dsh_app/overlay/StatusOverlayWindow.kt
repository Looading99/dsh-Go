package io.github.ccch1mneyyy.dsh_app.overlay

import android.content.Context
import android.content.Intent
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.PixelFormat
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.hardware.display.DisplayManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.provider.Settings
import android.util.Log
import android.util.TypedValue
import android.view.Choreographer
import android.view.Display
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.ViewConfiguration
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.TextView
import io.github.ccch1mneyyy.dsh_app.MainActivity
import kotlin.math.abs
import kotlin.math.ceil
import kotlin.math.max
import kotlin.math.min

/** Pure layout/formatting rules kept testable without an Android WindowManager. */
internal object StatusOverlayPolicy {
    fun windowFlags(passthrough: Boolean): Int {
        val base = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
        return if (passthrough) base or WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE else base
    }

    fun formatElapsed(elapsedMs: Long): String {
        val seconds = max(0L, elapsedMs / 1000L)
        if (seconds < 60L) return "${seconds}s"
        val minutes = seconds / 60L
        val rem = seconds % 60L
        return if (minutes < 60L) "%d:%02d".format(minutes, rem)
        else "%d:%02d:%02d".format(minutes / 60L, minutes % 60L, rem)
    }

    fun clampPosition(x: Int, y: Int, viewW: Int, viewH: Int, screenW: Int, screenH: Int, margin: Int): Pair<Int, Int> {
        val maxX = max(margin, screenW - viewW - margin)
        val maxY = max(margin, screenH - viewH - margin)
        return min(max(x, margin), maxX) to min(max(y, margin), maxY)
    }

    fun dotColor(phase: String): Int = when (phase) {
        "tool" -> Color.parseColor("#34D399")
        "attention" -> Color.parseColor("#FBBF24")
        "stopping" -> Color.parseColor("#F97316")
        "done" -> Color.parseColor("#22C55E")
        "error" -> Color.parseColor("#F87171")
        else -> Color.parseColor("#60A5FA") // thinking / replying / default
    }

    fun shouldPulse(phase: String): Boolean =
        phase == "thinking" || phase == "tool" || phase == "replying" || phase == "attention" || phase == "stopping"

    /**
     * Seamless circular marquee scroll offset in pixels. Holds at 0 for [initialPauseMs],
     * then scrolls continuously modulo (`textWidthPx + gapPx`) so the head follows the tail
     * without jumping back to start.
     */
    fun marqueeOffsetPx(
        elapsedMs: Long,
        textWidthPx: Float,
        viewWidthPx: Float,
        gapPx: Float,
        speedPxPerSec: Float,
        initialPauseMs: Long = 700L,
    ): Float {
        if (textWidthPx <= viewWidthPx || viewWidthPx <= 0f || speedPxPerSec <= 0f) return 0f
        val activeMs = elapsedMs - initialPauseMs
        if (activeMs <= 0L) return 0f
        val cycle = textWidthPx + gapPx
        if (cycle <= 0f) return 0f
        return ((activeMs / 1000f) * speedPxPerSec) % cycle
    }
}

/**
 * Custom seamless-loop marquee text view: draws a second copy behind a fixed gap so long
 * commands loop smoothly without snapping back to start, and keeps scrolling during drag.
 */
internal class SeamlessMarqueeView(context: Context) : View(context) {
    private val density = context.resources.displayMetrics.density
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = Color.parseColor("#F3F4F6")
        textSize = TypedValue.applyDimension(
            TypedValue.COMPLEX_UNIT_SP, 12f, context.resources.displayMetrics,
        )
        typeface = Typeface.create(Typeface.SANS_SERIF, Typeface.NORMAL)
    }
    private val gapPx = 36f * density
    private val speedPxPerSec = 38f * density

    private var currentText: String = ""
    private var textWidthPx: Float = 0f
    private var startUptimeMs: Long = 0L
    private var offsetPx: Float = 0f
    private var animating: Boolean = false

    private val frameCallback = object : Choreographer.FrameCallback {
        override fun doFrame(frameTimeNanos: Long) {
            if (!animating || !isAttachedToWindow) return
            val available = (width - paddingLeft - paddingRight).toFloat()
            if (textWidthPx <= available || available <= 0f) {
                offsetPx = 0f
                animating = false
                invalidate()
                return
            }
            val elapsed = SystemClock.uptimeMillis() - startUptimeMs
            offsetPx = StatusOverlayPolicy.marqueeOffsetPx(
                elapsedMs = elapsed,
                textWidthPx = textWidthPx,
                viewWidthPx = available,
                gapPx = gapPx,
                speedPxPerSec = speedPxPerSec,
            )
            invalidate()
            Choreographer.getInstance().postFrameCallback(this)
        }
    }

    init {
        isHorizontalFadingEdgeEnabled = true
        setFadingEdgeLength((12f * density).toInt())
    }

    fun setLabelText(value: String) {
        if (value == currentText) return
        currentText = value
        textWidthPx = paint.measureText(value)
        startUptimeMs = SystemClock.uptimeMillis()
        offsetPx = 0f
        updateAnimation()
        invalidate()
    }

    private fun shouldScroll(): Boolean {
        val available = (width - paddingLeft - paddingRight).toFloat()
        return isAttachedToWindow && available > 0f && textWidthPx > available
    }

    private fun updateAnimation() {
        val want = shouldScroll()
        if (want && !animating) {
            animating = true
            Choreographer.getInstance().postFrameCallback(frameCallback)
        } else if (!want && animating) {
            animating = false
            Choreographer.getInstance().removeFrameCallback(frameCallback)
            offsetPx = 0f
        }
    }

    override fun onMeasure(widthMeasureSpec: Int, heightMeasureSpec: Int) {
        val fm = paint.fontMetrics
        val desiredH = ceil((fm.descent - fm.ascent).toDouble()).toInt() + paddingTop + paddingBottom
        val w = resolveSize(ceil(textWidthPx.toDouble()).toInt() + paddingLeft + paddingRight, widthMeasureSpec)
        val h = resolveSize(desiredH, heightMeasureSpec)
        setMeasuredDimension(w, h)
    }

    override fun onSizeChanged(w: Int, h: Int, oldw: Int, oldh: Int) {
        super.onSizeChanged(w, h, oldw, oldh)
        updateAnimation()
    }

    override fun onAttachedToWindow() {
        super.onAttachedToWindow()
        startUptimeMs = SystemClock.uptimeMillis()
        updateAnimation()
    }

    override fun onDetachedFromWindow() {
        animating = false
        Choreographer.getInstance().removeFrameCallback(frameCallback)
        super.onDetachedFromWindow()
    }

    override fun getLeftFadingEdgeStrength(): Float = if (shouldScroll() && offsetPx > 1f) 1f else 0f

    override fun getRightFadingEdgeStrength(): Float = if (shouldScroll()) 1f else 0f

    override fun onDraw(canvas: Canvas) {
        if (currentText.isEmpty()) return
        val fm = paint.fontMetrics
        val baseline = (height - (fm.descent + fm.ascent)) / 2f
        val left = paddingLeft.toFloat()
        val available = (width - paddingLeft - paddingRight).toFloat()
        if (textWidthPx <= available) {
            canvas.drawText(currentText, left, baseline, paint)
            return
        }
        val cycle = textWidthPx + gapPx
        val x1 = left - offsetPx
        canvas.drawText(currentText, x1, baseline, paint)
        val x2 = x1 + cycle
        if (x2 < width - paddingRight) {
            canvas.drawText(currentText, x2, baseline, paint)
        }
    }
}

internal data class StatusOverlayState(
    val visible: Boolean,
    val phase: String,
    val text: String,
    val startedAtMs: Long?,
    val canStop: Boolean,
    val passthrough: Boolean,
)

/**
 * Lightweight, draggable status pill rendered via [WindowManager] while the app is
 * backgrounded and an agent turn is active. Supports both interactive mode (drag +
 * tap-to-open + emergency stop button) and touch-passthrough mode (`FLAG_NOT_TOUCHABLE`)
 * so screen-controlling agents are never intercepted.
 */
internal class StatusOverlayWindow(
    private val appContext: Context,
    private val onStopPressed: () -> Unit,
    private val onOpenApp: () -> Unit,
) {
    private var overlayContext: Context? = null
    private var wm: WindowManager? = null
    private val mainHandler = Handler(Looper.getMainLooper())
    private val prefs = appContext.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
    private val density = appContext.resources.displayMetrics.density
    private val touchSlop = ViewConfiguration.get(appContext).scaledTouchSlop

    private fun windowContext(): Context {
        overlayContext?.let { return it }
        val ctx = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            val display = appContext.getSystemService(DisplayManager::class.java)
                ?.getDisplay(Display.DEFAULT_DISPLAY)
            if (display != null) {
                appContext.createDisplayContext(display)
                    .createWindowContext(WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY, null)
            } else {
                appContext
            }
        } else {
            appContext
        }
        overlayContext = ctx
        return ctx
    }

    private fun windowManager(): WindowManager? {
        wm?.let { return it }
        return windowContext().getSystemService(WindowManager::class.java).also { wm = it }
    }

    private var rootView: LinearLayout? = null
    private var dotView: View? = null
    private var labelView: SeamlessMarqueeView? = null
    private var timerView: TextView? = null
    private var stopButton: FrameLayout? = null
    private var layoutParams: WindowManager.LayoutParams? = null
    private var currentState: StatusOverlayState? = null
    private var pulseLow = false

    private val tickRunnable = object : Runnable {
        override fun run() {
            val state = currentState ?: return
            if (!state.visible || rootView == null) return
            updateTimerText(state)
            if (StatusOverlayPolicy.shouldPulse(state.phase)) {
                pulseLow = !pulseLow
                dotView?.animate()?.alpha(if (pulseLow) 0.35f else 1.0f)?.setDuration(650L)?.start()
            } else {
                dotView?.animate()?.cancel()
                dotView?.alpha = 1.0f
            }
            mainHandler.postDelayed(this, TICK_MS)
        }
    }

    fun update(state: StatusOverlayState) {
        mainHandler.post {
            if (!state.visible || !Settings.canDrawOverlays(appContext)) {
                hideOnMain()
                return@post
            }
            currentState = state
            ensureView(state)
            applyState(state)
            mainHandler.removeCallbacks(tickRunnable)
            mainHandler.postDelayed(tickRunnable, TICK_MS)
        }
    }

    fun hide() {
        mainHandler.post { hideOnMain() }
    }

    private fun hideOnMain() {
        mainHandler.removeCallbacks(tickRunnable)
        currentState = null
        val view = rootView ?: return
        runCatching { windowManager()?.removeViewImmediate(view) }
        rootView = null
        dotView = null
        labelView = null
        timerView = null
        stopButton = null
        layoutParams = null
    }

    private fun ensureView(state: StatusOverlayState) {
        if (rootView != null) return
        val ctx = windowContext()
        val manager = windowManager() ?: return
        val container = LinearLayout(ctx).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(11), dp(6), dp(10), dp(6))
            elevation = dp(6).toFloat()
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(999).toFloat()
                setColor(Color.parseColor("#EE141822"))
                setStroke(max(1, dp(1)), Color.parseColor("#38FFFFFF"))
            }
        }

        val dot = View(ctx).apply {
            layoutParams = LinearLayout.LayoutParams(dp(8), dp(8)).apply {
                marginEnd = dp(7)
            }
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(StatusOverlayPolicy.dotColor(state.phase))
            }
        }
        container.addView(dot)

        val label = SeamlessMarqueeView(ctx).apply {
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        }
        container.addView(label)

        val timer = TextView(ctx).apply {
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f)
            setTextColor(Color.parseColor("#9CA3AF"))
            typeface = Typeface.MONOSPACE
            maxLines = 1
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                marginStart = dp(6)
            }
        }
        container.addView(timer)

        val stopBtn = FrameLayout(ctx).apply {
            layoutParams = LinearLayout.LayoutParams(dp(22), dp(22)).apply {
                marginStart = dp(8)
            }
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#38EF4444"))
            }
            val square = View(ctx).apply {
                layoutParams = FrameLayout.LayoutParams(dp(8), dp(8), Gravity.CENTER)
                background = GradientDrawable().apply {
                    shape = GradientDrawable.RECTANGLE
                    cornerRadius = dp(2).toFloat()
                    setColor(Color.parseColor("#FCA5A5"))
                }
            }
            addView(square)
            setOnClickListener {
                onStopPressed()
            }
        }
        container.addView(stopBtn)

        attachDragAndTap(container)

        val dm = appContext.resources.displayMetrics
        val pillWidth = min(dp(PILL_WIDTH_DP), dm.widthPixels - dp(24))
        val defaultX = (dm.widthPixels - pillWidth) / 2
        val defaultY = statusBarHeight() + dp(8)
        val savedX = prefs.getInt(KEY_X, defaultX)
        val savedY = prefs.getInt(KEY_Y, defaultY)
        val (clampedX, clampedY) = StatusOverlayPolicy.clampPosition(
            savedX, savedY, pillWidth, dp(34), dm.widthPixels, dm.heightPixels, dp(6),
        )

        val params = WindowManager.LayoutParams(
            pillWidth,
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            StatusOverlayPolicy.windowFlags(state.passthrough),
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = clampedX
            y = clampedY
        }

        val added = runCatching {
            manager.addView(container, params)
            true
        }.onFailure { err ->
            Log.w(TAG, "Failed to add status overlay window", err)
        }.getOrDefault(false)
        if (!added) return

        rootView = container
        dotView = dot
        labelView = label
        timerView = timer
        stopButton = stopBtn
        layoutParams = params
    }

    private fun applyState(state: StatusOverlayState) {
        val container = rootView ?: return
        val params = layoutParams ?: return
        (dotView?.background as? GradientDrawable)?.setColor(StatusOverlayPolicy.dotColor(state.phase))
        if (!StatusOverlayPolicy.shouldPulse(state.phase)) {
            dotView?.animate()?.cancel()
            dotView?.alpha = 1.0f
        }
        labelView?.setLabelText(state.text)
        updateTimerText(state)
        stopButton?.visibility = if (!state.passthrough && state.canStop) View.VISIBLE else View.GONE
        container.alpha = if (state.passthrough) 0.78f else 0.96f

        val desiredFlags = StatusOverlayPolicy.windowFlags(state.passthrough)
        if (params.flags != desiredFlags) {
            params.flags = desiredFlags
            runCatching { windowManager()?.updateViewLayout(container, params) }
        }
    }

    private fun updateTimerText(state: StatusOverlayState) {
        val started = state.startedAtMs
        val view = timerView ?: return
        if (started == null || started <= 0L || state.phase == "done" || state.phase == "error") {
            view.visibility = View.GONE
            return
        }
        view.visibility = View.VISIBLE
        view.text = StatusOverlayPolicy.formatElapsed(System.currentTimeMillis() - started)
    }

    private fun attachDragAndTap(container: View) {
        var downRawX = 0f
        var downRawY = 0f
        var startX = 0
        var startY = 0
        var dragging = false

        container.setOnTouchListener { view, event ->
            val params = layoutParams ?: return@setOnTouchListener false
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    downRawX = event.rawX
                    downRawY = event.rawY
                    startX = params.x
                    startY = params.y
                    dragging = false
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = (event.rawX - downRawX).toInt()
                    val dy = (event.rawY - downRawY).toInt()
                    if (!dragging && (abs(dx) > touchSlop || abs(dy) > touchSlop)) {
                        dragging = true
                    }
                    if (dragging) {
                        val dm = appContext.resources.displayMetrics
                        val (nx, ny) = StatusOverlayPolicy.clampPosition(
                            startX + dx,
                            startY + dy,
                            max(view.width, dp(120)),
                            max(view.height, dp(32)),
                            dm.widthPixels,
                            dm.heightPixels,
                            dp(6),
                        )
                        params.x = nx
                        params.y = ny
                        runCatching { windowManager()?.updateViewLayout(view, params) }
                    }
                    true
                }
                MotionEvent.ACTION_UP -> {
                    if (dragging) {
                        prefs.edit().putInt(KEY_X, params.x).putInt(KEY_Y, params.y).apply()
                    } else {
                        bringAppToFront()
                        onOpenApp()
                    }
                    true
                }
                else -> false
            }
        }
    }

    private fun bringAppToFront() {
        val intent = Intent(appContext, MainActivity::class.java).apply {
            addFlags(
                Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_SINGLE_TOP or
                    Intent.FLAG_ACTIVITY_REORDER_TO_FRONT,
            )
        }
        runCatching { appContext.startActivity(intent) }
    }

    private fun statusBarHeight(): Int {
        val id = appContext.resources.getIdentifier("status_bar_height", "dimen", "android")
        return if (id > 0) appContext.resources.getDimensionPixelSize(id) else dp(32)
    }

    private fun dp(value: Int): Int = (value * density + 0.5f).toInt()

    companion object {
        private const val TAG = "StatusOverlay"
        private const val PREFS_NAME = "dsh_status_overlay"
        private const val KEY_X = "x"
        private const val KEY_Y = "y"
        private const val TICK_MS = 1000L
        private const val PILL_WIDTH_DP = 224
    }
}
