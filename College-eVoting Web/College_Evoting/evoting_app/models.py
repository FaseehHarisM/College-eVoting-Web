from django.db import models

# Create your models here.
class login(models.Model):
    username=models.CharField(max_length=100)
    password=models.CharField(max_length=100)
    usertype=models.CharField(max_length=100)

class department(models.Model):
    name=models.CharField(max_length=100)

class course(models.Model):
    coursename=models.CharField(max_length=100)
    DEPARTMENT=models.ForeignKey(department, on_delete=models.CASCADE)

class batch(models.Model):
    start_year=models.CharField(max_length=100)
    end_year=models.CharField(max_length=100)

class student(models.Model):
    name=models.CharField(max_length=100)
    reg_no=models.CharField(max_length=100)
    phone=models.CharField(max_length=100)
    email= models.CharField(max_length=100)
    pin=models.CharField(max_length=100)
    po=models.CharField(max_length=100)
    sem=models.CharField(max_length=100)
    photo=models.CharField(max_length=100)
    COURSE=models.ForeignKey(course, on_delete=models.CASCADE)
    BATCH=models.ForeignKey(batch, on_delete=models.CASCADE)
    LOGIN=models.ForeignKey(login, on_delete=models.CASCADE)

class HOD(models.Model):
    name=models.CharField(max_length=100)
    phone=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    pin=models.CharField(max_length=100)
    po=models.CharField(max_length=100)
    place=models.CharField(max_length=100)
    LOGIN=models.ForeignKey(login, on_delete=models.CASCADE)
    DEPARTMENT=models.ForeignKey(department, on_delete=models.CASCADE)

class rule(models.Model):
    rule=models.CharField(max_length=100)



class election(models.Model):
    date=models.CharField(max_length=100)
    start_date=models.CharField(max_length=100)
    end_date=models.CharField(max_length=100)
    application_start=models.CharField(max_length=100)
    application_enddate=models.CharField(max_length=100)
    result_publishing_date=models.CharField(max_length=100)
    result_publishing_time=models.CharField(max_length=100)
    status=models.CharField(max_length=100)


class post(models.Model):
    postname=models.CharField(max_length=100)
    details=models.CharField(max_length=100)


class candidate(models.Model):
    POST=models.ForeignKey(post, on_delete=models.CASCADE)
    ELECTION=models.ForeignKey(election, on_delete=models.CASCADE)
    STUDENT=models.ForeignKey(student, on_delete=models.CASCADE)
    status=models.CharField(max_length=100)
    applying_date=models.CharField(max_length=100)
    reason=models.CharField(max_length=100)

class result(models.Model):
    ELECTION=models.ForeignKey(election, on_delete=models.CASCADE)
    CANDIDATE=models.ForeignKey(candidate, on_delete=models.CASCADE)
    result=models.CharField(max_length=100)

class vote(models.Model):
    time = models.CharField(max_length=200)
    date = models.CharField(max_length=200)
    USER = models.ForeignKey(student, default=1, on_delete=models.CASCADE)
    CANDIDATE = models.ForeignKey(candidate, default=1, on_delete=models.CASCADE)

class otp(models.Model):
    USER = models.ForeignKey(student, default=1, on_delete=models.CASCADE)
    otp = models.BigIntegerField()
    date = models.CharField(max_length=50)

class complaint(models.Model):
    STUDENT=models.ForeignKey(student, on_delete=models.CASCADE)
    date=models.CharField(max_length=100)
    complaint=models.CharField(max_length=100)
    reply=models.CharField(max_length=100)
    reply_date=models.CharField(max_length=100)

class review(models.Model):
    review=models.CharField(max_length=100)
    date=models.CharField(max_length=100)
    STUDENT=models.ForeignKey(student, on_delete=models.CASCADE)

class assign(models.Model):
    HOD=models.ForeignKey(HOD, on_delete=models.CASCADE)
    ELECTION=models.ForeignKey(election, on_delete=models.CASCADE)


class nota(models.Model):
    USER = models.ForeignKey(student, default=1, on_delete=models.CASCADE)
    ELECTION = models.ForeignKey(election, default=1, on_delete=models.CASCADE)
    POST=models.ForeignKey(post, on_delete=models.CASCADE)


