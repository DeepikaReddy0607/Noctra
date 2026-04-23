from django.urls import path
from .views import mess_menu

urlpatterns = [
     path('menu/', mess_menu),
]