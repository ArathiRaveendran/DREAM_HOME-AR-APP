from django.urls import path

from homeapp import views
urlpatterns=[
    path('',views.login),
    path('login1', views.login1),
    path('add_property',views.add_property),
    path('view_user',views.view_user),
    path('approve_plans',views.approve_plans),
    path('view_complaint',views.view_complaint),
    path('view_rating',views.view_rating),
    path('construction_material',views.construction_material),
    path('view_bookedmaterial',views.view_bookedmaterial),
    path('add_shop',views.add_shop),
    path('add_plan', views.add_plan),
    path('view_customized_plan',views.view_customized_plan),
    path('chat',views.chat),
    path('view_rating_architect',views.view_rating_architect),
    path('view_profile_exterior',views.view_profile_exterior),
    path('chat_exterior',views.chat_exterior),
    path('view_booking_ex',views.view_booking_ex),
    path('view_rating_exterior',views.view_rating_exterior),
    path('admin_home',views.admin_home),
    path('architect_home',views.architect_home),
    path('exterior_home',views.exterior_home),
    path('manage_property', views.manage_property),
    path('manage_shop', views.manage_shop),
    path('manage_designer', views.manage_designer),


]
