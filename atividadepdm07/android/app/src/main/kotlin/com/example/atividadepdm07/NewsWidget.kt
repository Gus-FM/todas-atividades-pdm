package com.example.atividadepdm07

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin

/**
 * Widget da tela inicial: mostra a manchete salva pelo app Flutter
 * através do pacote home_widget.
 */
class NewsWidget : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
    ) {
        for (appWidgetId in appWidgetIds) {
            val widgetData = HomeWidgetPlugin.getData(context)
            val views = RemoteViews(context.packageName, R.layout.news_widget).apply {
                val title = widgetData.getString("headline_title", null)
                setTextViewText(R.id.headline_title, title ?: "Sem manchete")

                val description = widgetData.getString("headline_description", null)
                setTextViewText(R.id.headline_description, description ?: "Abra o app para carregar")
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
