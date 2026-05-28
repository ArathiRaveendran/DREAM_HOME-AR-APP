from django.db import models

# Create your models here.
class login_table(models.Model):
    username=models.CharField(max_length=100)
    password=models.CharField(max_length=100)
    type=models.CharField(max_length=100)

class architectexterior_table(models.Model):
    LOGIN = models.ForeignKey(login_table, on_delete=models.CASCADE)
    first_name=models.CharField(max_length=100)
    last_name=models.CharField(max_length=100)
    house_name=models.CharField(max_length=100)
    place= models.CharField(max_length=100)
    city= models.CharField(max_length=100)
    pincode= models.BigIntegerField()
    phone= models.BigIntegerField()
    email= models.CharField(max_length=100)
    type= models.CharField(max_length=100)



class plan_table(models.Model):
    ARCHITECTEXTERIOR= models.ForeignKey(architectexterior_table, on_delete=models.CASCADE)
    plan_name=models.CharField(max_length=100)
    image=models.FileField()
    description=models.CharField(max_length=100)
    status=models.CharField(max_length=100)

class property_table(models.Model):
    location=models.CharField(max_length=100)
    property_name=models.CharField(max_length=100)
    contact=models.BigIntegerField()
    image=models.FileField()
    description=models.CharField(max_length=100)

class exteriordesign_table(models.Model):
    ARCHITECTEXTERIOR = models.ForeignKey(architectexterior_table, on_delete=models.CASCADE)
    image=models.FileField()
    description=models.CharField(max_length=100)
    status=models.CharField(max_length=100)

class user_table(models.Model):
    LOGIN=models.ForeignKey(login_table, on_delete=models.CASCADE)
    firstname=models.CharField(max_length=100)
    lastname=models.CharField(max_length=100)
    gender=models.CharField(max_length=100)
    age=models.BigIntegerField()
    housename=models.CharField(max_length=100)
    place=models.CharField(max_length=100)
    post=models.CharField(max_length=100)
    district=models.CharField(max_length=100)
    state=models.CharField(max_length=100)
    pincode=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    phone=models.BigIntegerField()

class complaint_table(models.Model):
    USER= models.ForeignKey(user_table, on_delete=models.CASCADE)
    complaint= models.CharField(max_length=100)
    date= models.CharField(max_length=100)
    status= models.CharField(max_length=100)

class rating_table(models.Model):
    USER=models.ForeignKey(user_table, on_delete=models.CASCADE)
    ARCHITECHEXTERIOR=models.ForeignKey(architectexterior_table, on_delete=models.CASCADE)
    rating=models.CharField(max_length=100)
    date=models.CharField(max_length=100)

class construction_table(models.Model):
    type=models.CharField(max_length=100)
    name=models.CharField(max_length=100)
    image=models.FileField()
    price=models.BigIntegerField()
    stock=models.CharField(max_length=100)

class customizedplan_table(models.Model):
    USER = models.ForeignKey(user_table, on_delete=models.CASCADE)
    ARCHITECHEXTERIOR=models.ForeignKey(architectexterior_table, on_delete=models.CASCADE)
    description=models.CharField(max_length=100)
    plan=models.CharField(max_length=100)
    status=models.CharField(max_length=100)
    budget=models.BigIntegerField()

class shops_table(models.Model):
    LOGIN=models.ForeignKey(login_table, on_delete=models.CASCADE)
    type=models.CharField(max_length=100)
    name=models.CharField(max_length=100)
    place=models.CharField(max_length=100)
    post=models.CharField(max_length=100)
    pin=models.BigIntegerField()
    email=models.CharField(max_length=100)
    contact=models.BigIntegerField()
    district=models.CharField(max_length=100)

class chat_table(models.Model):
    LOGIN=models.ForeignKey(login_table, on_delete=models.CASCADE,related_name='abc')
    LOGIN=models.ForeignKey(login_table, on_delete=models.CASCADE,related_name='abc')
    message=models.CharField(max_length=100)
    date=models.CharField(max_length=100)

class design_bookitem(models.Model):
    CONSTRUCTION=models.ForeignKey(construction_table, on_delete=models.CASCADE)
    USER=models.ForeignKey(user_table, on_delete=models.CASCADE)
    date=models.CharField(max_length=100)
    status=models.CharField(max_length=100)

class design_book(models.Model):
    USER = models.ForeignKey(user_table, on_delete=models.CASCADE)
    totalamount=models.BigIntegerField()
    date = models.CharField(max_length=100)


























