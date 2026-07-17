package com.example.m3_demo_app

import android.content.Context
import android.view.View
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.Menu
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.outlined.Home
import androidx.compose.material.icons.outlined.Person
import androidx.compose.material.icons.outlined.Search
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.unit.dp
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class ComposeNavRailViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val creationParams = args as? Map<String, Any>
        return ComposeNavRailView(context, viewId, creationParams)
    }
}

class ComposeNavRailView(
    private val context: Context,
    id: Int,
    creationParams: Map<String, Any>?
) : PlatformView {

    private val composeView = ComposeView(context).apply {
        setContent {
            MaterialTheme {
                ExpressiveNavRailDemo()
            }
        }
    }

    override fun getView(): View {
        return composeView
    }

    override fun dispose() {}
}

@Composable
fun ExpressiveNavRailDemo() {
    var selectedItem by remember { mutableIntStateOf(0) }
    var isExpanded by remember { mutableStateOf(false) }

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
            modifier = Modifier.padding(16.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Text(
                text = "Native Compose M3 Expressive Navigation Rail",
                style = MaterialTheme.typography.titleMedium,
                color = MaterialTheme.colorScheme.onSurface
            )
            Spacer(modifier = Modifier.height(12.dp))

            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(260.dp)
            ) {
                NavigationRail(
                    header = {
                        IconButton(onClick = { isExpanded = !isExpanded }) {
                            Icon(Icons.Default.Menu, contentDescription = "Toggle Rail")
                        }
                        Spacer(modifier = Modifier.height(4.dp))
                        FloatingActionButton(
                            onClick = { },
                            shape = RoundedCornerShape(14.dp),
                            elevation = FloatingActionButtonDefaults.elevation(0.dp)
                        ) {
                            Icon(Icons.Default.Add, contentDescription = "Add")
                        }
                    },
                    containerColor = MaterialTheme.colorScheme.surfaceContainerHighest,
                    modifier = Modifier.fillMaxHeight()
                ) {
                    Spacer(modifier = Modifier.weight(1f))
                    NavigationRailItem(
                        icon = {
                            Icon(
                                if (selectedItem == 0) Icons.Default.Home else Icons.Outlined.Home,
                                contentDescription = "Home"
                            )
                        },
                        label = { Text("Home") },
                        selected = selectedItem == 0,
                        onClick = { selectedItem = 0 }
                    )
                    NavigationRailItem(
                        icon = {
                            BadgedBox(badge = { Badge { Text("3") } }) {
                                Icon(
                                    if (selectedItem == 1) Icons.Default.Search else Icons.Outlined.Search,
                                    contentDescription = "Search"
                                )
                            }
                        },
                        label = { Text("Search") },
                        selected = selectedItem == 1,
                        onClick = { selectedItem = 1 }
                    )
                    NavigationRailItem(
                        icon = {
                            Icon(
                                if (selectedItem == 2) Icons.Default.Person else Icons.Outlined.Person,
                                contentDescription = "Profile"
                            )
                        },
                        label = { Text("Profile") },
                        selected = selectedItem == 2,
                        onClick = { selectedItem = 2 }
                    )
                    Spacer(modifier = Modifier.weight(1f))
                }

                Spacer(modifier = Modifier.width(16.dp))

                Box(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(16.dp),
                    contentAlignment = Alignment.Center
                ) {
                    val label = when (selectedItem) {
                        0 -> "Home View Active"
                        1 -> "Search View Active (3 unread)"
                        else -> "Profile View Active"
                    }
                    Text(
                        text = label,
                        style = MaterialTheme.typography.bodyLarge,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }
        }
    }
}
