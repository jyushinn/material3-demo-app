package com.example.m3_demo_app

import android.content.Context
import android.view.View
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Info
import androidx.compose.material.icons.filled.List
import androidx.compose.material.icons.filled.ViewColumn
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.platform.ViewCompositionStrategy
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.DialogProperties
import androidx.lifecycle.setViewTreeLifecycleOwner
import androidx.savedstate.setViewTreeSavedStateRegistryOwner
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class ComposeSplitLayoutViewFactory(private val activity: FlutterFragmentActivity) : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val creationParams = args as? Map<String, Any>
        return ComposeSplitLayoutView(activity, context, viewId, creationParams)
    }
}

class ComposeSplitLayoutView(
    private val activity: FlutterFragmentActivity,
    private val context: Context,
    id: Int,
    creationParams: Map<String, Any>?
) : PlatformView {

    private val composeView = ComposeView(context).apply {
        setViewTreeLifecycleOwner(activity)
        setViewTreeSavedStateRegistryOwner(activity)
        setViewCompositionStrategy(ViewCompositionStrategy.DisposeOnViewTreeLifecycleDestroyed)
        setContent {
            MaterialTheme {
                ComposeSplitLayoutDemo()
            }
        }
    }

    override fun getView(): View {
        return composeView
    }

    override fun dispose() {}
}

@Composable
fun ComposeSplitLayoutDemo() {
    var selectedItemIndex by remember { mutableIntStateOf(0) }
    var showLeftDialog by remember { mutableStateOf(false) }
    var showRightDialog by remember { mutableStateOf(false) }
    var usePlatformDefaultWidth by remember { mutableStateOf(true) }

    Card(
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.surfaceContainerLow
        ),
        shape = RoundedCornerShape(16.dp),
        modifier = Modifier
            .fillMaxWidth()
            .padding(4.dp)
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(12.dp)
        ) {
            // Header
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.SpaceBetween,
                modifier = Modifier.fillMaxWidth()
            ) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Icon(
                        Icons.Default.ViewColumn,
                        contentDescription = null,
                        tint = MaterialTheme.colorScheme.primary
                    )
                    Spacer(modifier = Modifier.width(8.dp))
                    Column {
                        Text(
                            text = "Native Android Compose ListDetailPaneScaffold",
                            style = MaterialTheme.typography.titleSmall,
                            color = MaterialTheme.colorScheme.onSurface
                        )
                        Text(
                            text = "Material 3 Android Dual-Pane Layout & Dialog positioning",
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }
            }

            Spacer(modifier = Modifier.height(8.dp))

            // Settings control
            Row(
                verticalAlignment = Alignment.CenterVertically,
                modifier = Modifier
                    .fillMaxWidth()
                    .background(
                        MaterialTheme.colorScheme.surfaceContainerHigh,
                        shape = RoundedCornerShape(8.dp)
                    )
                    .padding(horizontal = 8.dp, vertical = 4.dp)
            ) {
                Checkbox(
                    checked = usePlatformDefaultWidth,
                    onCheckedChange = { usePlatformDefaultWidth = it }
                )
                Text(
                    text = "usePlatformDefaultWidth (Use Native Window Bounds for Dialog)",
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurface
                )
            }

            Spacer(modifier = Modifier.height(12.dp))

            // Split Layout Body
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(260.dp),
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                // Left Pane (List Pane)
                Surface(
                    shape = RoundedCornerShape(12.dp),
                    color = MaterialTheme.colorScheme.surfaceContainer,
                    border = CardDefaults.outlinedCardBorder(),
                    modifier = Modifier
                        .weight(1f)
                        .fillMaxHeight()
                ) {
                    Column(
                        modifier = Modifier
                            .padding(10.dp)
                            .fillMaxSize(),
                        verticalArrangement = Arrangement.SpaceBetween
                    ) {
                        Column {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                Icon(Icons.Default.List, contentDescription = null, modifier = Modifier.size(18.dp), tint = MaterialTheme.colorScheme.primary)
                                Spacer(modifier = Modifier.width(4.dp))
                                Text(
                                    text = "Left Pane (List)",
                                    style = MaterialTheme.typography.labelLarge,
                                    color = MaterialTheme.colorScheme.primary
                                )
                            }
                            Spacer(modifier = Modifier.height(8.dp))
                            listOf("Article #1 - M3 Split", "Article #2 - Dialog Scoping", "Article #3 - Window Insets").forEachIndexed { idx, title ->
                                FilterChip(
                                    selected = selectedItemIndex == idx,
                                    onClick = { selectedItemIndex = idx },
                                    label = { Text(title, style = MaterialTheme.typography.bodySmall) },
                                    modifier = Modifier.fillMaxWidth().padding(vertical = 2.dp)
                                )
                            }
                        }

                        Button(
                            onClick = { showLeftDialog = true },
                            modifier = Modifier.fillMaxWidth(),
                            colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.secondary)
                        ) {
                            Text("Left Pane Dialog", style = MaterialTheme.typography.labelSmall)
                        }
                    }
                }

                // Right Pane (Detail Pane)
                Surface(
                    shape = RoundedCornerShape(12.dp),
                    color = MaterialTheme.colorScheme.surfaceContainerHigh,
                    border = CardDefaults.outlinedCardBorder(),
                    modifier = Modifier
                        .weight(1.4f)
                        .fillMaxHeight()
                ) {
                    Column(
                        modifier = Modifier
                            .padding(10.dp)
                            .fillMaxSize(),
                        verticalArrangement = Arrangement.SpaceBetween
                    ) {
                        Column {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                Icon(Icons.Default.Info, contentDescription = null, modifier = Modifier.size(18.dp), tint = MaterialTheme.colorScheme.tertiary)
                                Spacer(modifier = Modifier.width(4.dp))
                                Text(
                                    text = "Right Pane (Detail)",
                                    style = MaterialTheme.typography.labelLarge,
                                    color = MaterialTheme.colorScheme.tertiary
                                )
                            }
                            Spacer(modifier = Modifier.height(8.dp))
                            Text(
                                text = if (selectedItemIndex == 0)
                                    "Android Compose ListDetailPaneScaffold splits content dynamically across window size classes."
                                else if (selectedItemIndex == 1)
                                    "Dialogs in Compose default to Window-level scope via DialogProperties."
                                else
                                    "PlatformViews integrate Android Compose natively into Flutter UI.",
                                style = MaterialTheme.typography.bodyMedium
                            )
                        }

                        Button(
                            onClick = { showRightDialog = true },
                            modifier = Modifier.fillMaxWidth(),
                            colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.tertiary)
                        ) {
                            Text("Right Pane Dialog", style = MaterialTheme.typography.labelSmall)
                        }
                    }
                }
            }

            // Dialogs
            if (showLeftDialog) {
                AlertDialog(
                    onDismissRequest = { showLeftDialog = false },
                    confirmButton = {
                        TextButton(onClick = { showLeftDialog = false }) {
                            Text("Close")
                        }
                    },
                    title = { Text("Left Pane Scoped Dialog") },
                    text = { Text("This dialog demonstrates Jetpack Compose AlertDialog behavior inside Flutter PlatformViews.") },
                    properties = DialogProperties(usePlatformDefaultWidth = usePlatformDefaultWidth)
                )
            }

            if (showRightDialog) {
                AlertDialog(
                    onDismissRequest = { showRightDialog = false },
                    confirmButton = {
                        TextButton(onClick = { showRightDialog = false }) {
                            Text("Close")
                        }
                    },
                    title = { Text("Right Pane Scoped Dialog") },
                    text = { Text("Detail pane scoped modal dialog.") },
                    properties = DialogProperties(usePlatformDefaultWidth = usePlatformDefaultWidth)
                )
            }
        }
    }
}
