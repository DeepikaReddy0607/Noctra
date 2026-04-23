from django.db import models

class Day(models.TextChoices):
    MON = "Mon", "Monday"
    TUE = "Tue", "Tuesday"
    WED = "Wed", "Wednesday"
    THU = "Thu", "Thursday"
    FRI = "Fri", "Friday"
    SAT = "Sat", "Saturday"
    SUN = "Sun", "Sunday"


class MealType(models.TextChoices):
    BREAKFAST = "Breakfast", "Breakfast"
    LUNCH = "Lunch", "Lunch"
    SNACKS = "Snacks", "Snacks"
    DINNER = "Dinner", "Dinner"


class MessMenu(models.Model):
    day = models.CharField(max_length=3, choices=Day.choices)
    meal_type = models.CharField(max_length=20, choices=MealType.choices)

    # FULL TEXT OF THAT CELL (multiple lines allowed)
    items = models.TextField()

    # optional future-proofing
    is_active = models.BooleanField(default=True)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        unique_together = ('day', 'meal_type')  # 🔥 critical
        ordering = ['day', 'meal_type']

    def __str__(self):
        return f"{self.day} - {self.meal_type}"