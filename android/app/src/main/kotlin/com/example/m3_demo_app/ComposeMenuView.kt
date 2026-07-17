package com.example.m3_demo_app

import android.content.Context
import android.view.View
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.MoreVert
import androidx.compose.material.icons.outlined.ContentCopy
import androidx.compose.material.icons.outlined.Delete
import androidx.compose.material.icons.outlined.Edit
import androidx.compose.material.icons.outlined.Share
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.unit.dp
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class ComposeMenuViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val creationParams = args as? Map<String, Any>
        return ComposeMenuView(context, viewId, creationParams)
    }
}

class ComposeMenuView(
    private val context: Context,
    id: Int,
    creationParams: Map<String, Any>?
) : PlatformView {

    private val composeView = ComposeView(context).apply {
        setContent {
            MaterialTheme {
                ExpressiveMenuDemo()
            }
        }
    }

    override fun getView(): View {
        return composeView
    }

    override fun dispose() {}
}

@Composable
fun ExpressiveMenuDemo() {
    var expanded by remember { mutableStateOf(false) }
    var selectedOption by remember { mutableStateOf("Trigger Expressive Menu") }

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
            modifier = Modifier
                .fillMaxWidth()
                .padding(16.dp),
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.Center
        ) {
            Text(
                text = "Native Jetpack Compose M3 Expressive Menu",
                style = MaterialTheme.typography.titleMedium,
                color = MaterialTheme.colorScheme.onSurface
            )
            Spacer(modifier = Modifier.height(4.dp))
            Text(
                text = "Embedded via AndroidView (PlatformView)",
                style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
            Spacer(modifier = Modifier.height(16.dp))

            Box(
                modifier = Modifier.wrapContentSize(Alignment.TopStart)
            ) {
                Button(
                    onClick = { expanded = true },
                    shape = RoundedCornerShape(14.dp)
                ) {
                    Icon(Icons.Default.MoreVert, contentDescription = null)
                    Spacer(modifier = Modifier.width(8.dp))
                    Text(selectedOption)
                }

                DropdownMenu(
                    expanded = expanded,
                    onDismissRequest = { expanded = false },
                    shape = RoundedCornerShape(16.dp),
                    containerColor = MaterialTheme.colorScheme.surfaceContainerHighest
                ) {
                    DropdownMenuItem(
                        text = { Text("Edit & Format") },
                        leadingIcon = { Icon(Icons.Outlined.Edit, contentDescription = null) },
                        trailingIcon = { Text("⌘E", style = MaterialTheme.typography.labelSmall) },
                        onClick = {
                            selectedOption = "Edit & Format"
                            expanded = false
                        }
                    )
                    DropdownMenuItem(
                        text = { Text("Duplicate Item") },
                        leadingIcon = { Icon(Icons.Outlined.ContentCopy, contentDescription = null) },
                        onClick = {
                            selectedOption = "Duplicate Item"
                            expanded = false
                        }
                    )
                    HorizontalDivider(modifier = Modifier.padding(vertical = 4.dp))
                    DropdownMenuItem(
                        text = { Text("Share Component") },
                        leadingIcon = { Icon(Icons.Outlined.Share, contentDescription = null) },
                        trailingIcon = {
                            Badge(
                                containerColor = MaterialTheme.colorScheme.primaryContainer,
                                contentColor = MaterialTheme.colorScheme.onPrimaryContainer
                            ) {
                                Text("New")
                            }
                        },
                        onClick = {
                            selectedOption = "Share Component"
                            expanded = false
                        }
                    )
                    DropdownMenuItem(
                        text = {
                            Text(
                                "Delete Action",
                                color = MaterialTheme.colorScheme.error
                            )
                        },
                        leadingIcon = {
                            Icon(
                                Icons.Outlined.Delete,
                                contentDescription = null,
                                tint = MaterialTheme.colorScheme.error
                            )
                        },
                        onClick = {
                            selectedOption = "Delete Action"
                            expanded = false
                        }
                    )
                }
            }
        }
    }
}
