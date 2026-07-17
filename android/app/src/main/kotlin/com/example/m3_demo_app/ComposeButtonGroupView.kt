package com.example.m3_demo_app

import android.content.Context
import android.view.View
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Done
import androidx.compose.material.icons.filled.FormatBold
import androidx.compose.material.icons.filled.FormatItalic
import androidx.compose.material.icons.filled.FormatUnderlined
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.unit.dp
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class ComposeButtonGroupViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val creationParams = args as? Map<String, Any>
        return ComposeButtonGroupView(context, viewId, creationParams)
    }
}

class ComposeButtonGroupView(
    private val context: Context,
    id: Int,
    creationParams: Map<String, Any>?
) : PlatformView {

    private val composeView = ComposeView(context).apply {
        setContent {
            MaterialTheme {
                ExpressiveButtonGroupDemo()
            }
        }
    }

    override fun getView(): View {
        return composeView
    }

    override fun dispose() {}
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ExpressiveButtonGroupDemo() {
    var selectedIndex by remember { mutableIntStateOf(0) }
    val options = listOf("Day", "Week", "Month", "Year")

    var selectedFormat by remember { mutableStateOf(setOf(0)) }

    Card(
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.surfaceContainerHigh
        ),
        shape = RoundedCornerShape(20.dp),
        modifier = Modifier
            .fillMaxWidth()
            .padding(8.dp)
    ) {
        Column(
            modifier = Modifier.padding(20.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Text(
                text = "Native Compose M3 Expressive Button Groups",
                style = MaterialTheme.typography.titleMedium,
                color = MaterialTheme.colorScheme.onSurface
            )
            Spacer(modifier = Modifier.height(4.dp))
            Text(
                text = "Single Choice & Multi-Choice Segmented Button Rows",
                style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
            Spacer(modifier = Modifier.height(16.dp))

            // Single Select
            Text(
                text = "Single-Select Segmented Row",
                style = MaterialTheme.typography.labelMedium,
                color = MaterialTheme.colorScheme.primary
            )
            Spacer(modifier = Modifier.height(8.dp))
            SingleChoiceSegmentedButtonRow(
                modifier = Modifier.fillMaxWidth()
            ) {
                options.forEachIndexed { index, label ->
                    SegmentedButton(
                        shape = SegmentedButtonDefaults.itemShape(index = index, count = options.size),
                        onClick = { selectedIndex = index },
                        selected = index == selectedIndex
                    ) {
                        Text(label)
                    }
                }
            }

            Spacer(modifier = Modifier.height(20.dp))

            // Multi Select Text Formatting
            Text(
                text = "Multi-Select Rich Formatting Group",
                style = MaterialTheme.typography.labelMedium,
                color = MaterialTheme.colorScheme.primary
            )
            Spacer(modifier = Modifier.height(8.dp))
            MultiChoiceSegmentedButtonRow {
                SegmentedButton(
                    shape = SegmentedButtonDefaults.itemShape(index = 0, count = 3),
                    checked = selectedFormat.contains(0),
                    onCheckedChange = {
                        selectedFormat = if (it) selectedFormat + 0 else selectedFormat - 0
                    },
                    icon = {
                        if (selectedFormat.contains(0)) Icon(Icons.Default.Done, contentDescription = null)
                    }
                ) {
                    Icon(Icons.Default.FormatBold, contentDescription = "Bold")
                }
                SegmentedButton(
                    shape = SegmentedButtonDefaults.itemShape(index = 1, count = 3),
                    checked = selectedFormat.contains(1),
                    onCheckedChange = {
                        selectedFormat = if (it) selectedFormat + 1 else selectedFormat - 1
                    },
                    icon = {
                        if (selectedFormat.contains(1)) Icon(Icons.Default.Done, contentDescription = null)
                    }
                ) {
                    Icon(Icons.Default.FormatItalic, contentDescription = "Italic")
                }
                SegmentedButton(
                    shape = SegmentedButtonDefaults.itemShape(index = 2, count = 3),
                    checked = selectedFormat.contains(2),
                    onCheckedChange = {
                        selectedFormat = if (it) selectedFormat + 2 else selectedFormat - 2
                    },
                    icon = {
                        if (selectedFormat.contains(2)) Icon(Icons.Default.Done, contentDescription = null)
                    }
                ) {
                    Icon(Icons.Default.FormatUnderlined, contentDescription = "Underline")
                }
            }
        }
    }
}
