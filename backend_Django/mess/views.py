from django.shortcuts import render
# mess/views.py

from rest_framework.decorators import api_view, permission_classes
from rest_framework.response import Response
from .models import MessMenu, Day, MealType
import datetime
from rest_framework.permissions import AllowAny


@api_view(['GET'])
@permission_classes([AllowAny])
def mess_menu(request):
    """
    Final API Response:

    {
        "menu": {
            "Breakfast": {"Mon": "...", "Tue": "...", ...},
            "Lunch": {...},
            "Snacks": {...},
            "Dinner": {...}
        },
        "today": "Fri"
    }
    """

    # 🔹 fixed order (important for UI consistency)
    days_order = [d.value for d in Day]
    meals_order = [m.value for m in MealType]

    # 🔹 initialize full structure (prevents missing keys)
    structured_data = {
        meal: {day: "" for day in days_order}
        for meal in meals_order
    }

    # 🔹 fetch active entries
    queryset = MessMenu.objects.filter(is_active=True)

    # 🔹 fill data
    for entry in queryset:
        structured_data[entry.meal_type][entry.day] = entry.items

    # 🔹 get today's day (for UI highlight)
    today = datetime.datetime.today().strftime('%a')

    return Response({
        "menu": structured_data,
        "today": today
    })