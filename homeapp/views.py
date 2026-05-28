from django.http import HttpResponse
from django.shortcuts import render

# Create your views here.
from homeapp.models import *


def login(request):
    return render(request,"Admin/login.html")

def login1(request):
    username=request.POST['textfield']
    password=request.POST['textfield2']
    ob = login_table.objects.get(username=username,password=password)
    if ob.type == 'admin':
        return HttpResponse('''<script>alert("valid");window.location="/admin_home"</script>''')
    elif ob.type=='architect':
        return HttpResponse('''<script>alert("valid");window.location="/architect_home"</script>''')
    elif ob.type=='exterior':
        return HttpResponse('''<script>alert("valid");window.location="/exterior_home"</script>''')
    else:
        return HttpResponse('''<script>alert("invalid");window.location="/login"</script>''')


def add_property(request):
    return render(request,"Admin/add_property.html")

def view_user(request):
    return render(request,"Admin/view_user.html")

def approve_plans(request):
    return render(request,"Admin/approve_plans.html")

def view_complaint(request):
    return render(request,"Admin/view_complaint.html")

def view_rating(request):
    return render(request,"Admin/view_rating.html")

def construction_material(request):
    return render(request,"Admin/construction_material.html")

def view_bookedmaterial(request):
    return render(request,"Admin/view_bookedmaterial.html")

def add_shop(request):
    return render(request,"Admin/add_shop.html")

def add_plan(request):
    return render(request,"Archietect/add_plan.html")

def manage_plan(request):
    return render(request,"Archietect/manage_plan.html")

def view_customized_plan(request):
    return render(request,"Archietect/view_customized_plan.html")

def chat(request):
    return render(request,"Archietect/chat.html")

def view_rating_architect(request):
    return render(request,"Archietect/view_rating_architect.html")

def view_profile_exterior(request):
    return render(request,"Exterior/view_profile_exterior.html")

def chat_exterior(request):
    return render(request,"Exterior/chat_exterior.html")

def view_booking_ex(request):
    return render(request,"Exterior/view_booking_ex.html")

def view_rating_exterior(request):
    return render(request,"Exterior/view_rating_exterior.html")

def admin_home(request):
    return render(request,"Admin/admin_home.html")

def architect_home(request):
    return render(request,"Archietect/architect_home.html")

def exterior_home(request):
    return render(request,"Exterior/exterior_home.html")

def manage_property(request):
    return render(request,"Admin/manage_property.html")


def manage_shop(request):
    return render(request,"Admin/manage_shop.html")

def manage_designer(request):
    return render(request,"Admin/manage_designer.html")





































