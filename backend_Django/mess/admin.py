from django.contrib import admin
from .models import MessMenu

@admin.register(MessMenu)
class MessMenuAdmin(admin.ModelAdmin):
    list_display = ('day', 'meal_type', 'is_active')
    list_filter = ('day', 'meal_type')
    search_fields = ('items',)