import datetime
import random
import smtplib
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText

from django.core.files.storage import FileSystemStorage
from django.db.models import Q
from django.http import HttpResponse, JsonResponse
from django.shortcuts import render, redirect

# Create your views here.
from evoting_app.models import *


import json
from web3 import Web3, HTTPProvider

# truffle development blockchain address
blockchain_address = 'http://127.0.0.1:7545'
# Client instance to interact with the blockchain
web3 = Web3(HTTPProvider(blockchain_address))
# Set the default account (so we don't need to set the "from" for every transaction call)
web3.eth.defaultAccount = web3.eth.accounts[0]

compiled_contract_path = r"C:\Users\fasee\PycharmProjects\College_Evoting\evoting_app\static\blockchain\build\contracts\StructDemo.json"
# Deployed contract address (see migrate command output: contract address)
deployed_contract_address = '0x8aA23C959Bd0b0369DC86BB4e93F8657462E027E'
def logins(request):
    import datetime
    t = datetime.datetime.now().strftime("%H")
    print(t)
    print(int(t[1]) >= 9 and int(t[1]), t)
    if int(t[1]) >= 9 and int(t) <= 22:
        e = election.objects.filter(date=datetime.datetime.now().date(), status="ongoing")
        if e.exists():
            request.session['eid'] = e[0].id
            return render(request, "login_index.html", {"data": 1})
        else:
            return render(request, "login_index.html", {"data": 0})
    elif int(t) >= 10 and int(t) <= 22:
        e = election.objects.filter(date=datetime.datetime.now().date(), status="ongoing")
        if e.exists():
            request.session['eid'] = e[0].id
            return render(request, "login_index.html", {"data": 1})
        else:
            return render(request, "login_index.html", {"data": 0})
    else:
        return render(request, "login_index.html", {"data": 0})


def login_post(request):
    username1 = request.POST['textfield']
    password1 = request.POST['textfield2']
    res = login.objects.filter(username=username1, password=password1)

    if res.exists():
        res = res[0]
        request.session['lid'] = res.id
        request.session['lin'] = "lg"
        if res.usertype == 'admin':
            return HttpResponse('<script>alert("login successful");window.location="/admin_home"</script>')
        elif res.usertype == 'hod':
            return HttpResponse('<script>alert("login successful");window.location="/HOD_home"</script>')
        else:
            return HttpResponse('<script>alert("login failed");window.location="/login"</script>')
    return HttpResponse('<script>alert("Wrong Information");window.location="/"</script>')


def forgot_password_web(request):

    return render(request, 'forgot_password.html')

def forgot_password_web_post(request):
    email = request.POST['textfield']
    data = login.objects.filter(username=email)
    if data.exists():
        pwd = data[0].password

        import smtplib
        s = smtplib.SMTP(host='smtp.gmail.com', port=587)
        s.starttls()
        s.login("collegeevoting.project@gmail.com", "udab ebzh pnjh lkkf")
        msg = MIMEMultipart()  # create a message.........."
        msg['From'] = "collegeevoting.project@gmail.com"
        msg['To'] = email
        msg['Subject'] = "Your Password "
        body = "Your Password is:- - " + str(pwd)
        msg.attach(MIMEText(body, 'plain'))
        s.send_message(msg)


    return render(request, 'forgot_password.html')


def logout(request):
    request.session['lin'] = ""
    return HttpResponse('<script>alert("Logout Successful");window.location="/"</script>')


def admin_home(request):
    request.session['head'] = ""
    return render(request, 'admin/index.html')


def add_department(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD DEPARTMENT"
    return render(request, 'admin/Add_Department.html')


def add_department_post(request):
    department1 = request.POST['department']
    i = department.objects.filter(name=department1)
    if i.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/add_department"</script>')

    else:
        obj = department()
        obj.name = department1
        obj.save()

        return HttpResponse('<script>alert("added");window.location="/view_department"</script>')


def view_department(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW DEPARTMENT"
    data = department.objects.all()
    return render(request, 'admin/View_Department.html', {"data": data})


def delete_department(request, id):
    department.objects.get(id=id).delete()

    return HttpResponse('<script>alert("Deleted");window.location="/view_department"</script>')


def add_course(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD COURSE"
    data = department.objects.all()
    return render(request, 'admin/Add_Course.html', {"data": data})


def add_course_post(request):
    department1 = request.POST['department']
    course1 = request.POST['textfield2']

    if course.objects.filter(coursename=course1).exists():
        return HttpResponse('<script>alert("Alredy exist");window.location="/add_course"</script>')

    else:

        obj = course()
        obj.coursename = course1
        obj.DEPARTMENT_id = department1
        obj.save()

        return HttpResponse('<script>alert("added");window.location="/view_course"</script>')


def view_course(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW COURSE"
    data = course.objects.all()
    return render(request, 'admin/View_Course.html', {"data": data})


def edit_course(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "EDIT COURSE"
    data1 = department.objects.all
    data = course.objects.get(id=id)
    return render(request, 'admin/edit_course.html', {'data': data, 'data1': data1})


def edit_course_post(request, id):
    department1 = request.POST['department']
    course1 = request.POST['textfield2']

    course.objects.filter(id=id).update(coursename=course1, DEPARTMENT=department1)

    return HttpResponse('<script>alert("updated");window.location="/view_course"</script>')


def delete_course(request, id):
    course.objects.get(id=id).delete()

    return HttpResponse('<script>alert("Deleted");window.location="/view_course"</script>')


def add_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD HOD"
    data = department.objects.all()
    return render(request, 'admin/HOD_Management(Add).html', {"data": data})


def add_HOD_post(request):
    name1 = request.POST['textfield']
    phonenumber1 = request.POST['textfield2']
    emailid1 = request.POST['textfield3']
    pin1 = request.POST['textfield4']
    post1 = request.POST['textfield5']
    place1 = request.POST['textfield6']
    department1 = request.POST['select1']
    i = login.objects.filter(username=emailid1)

    if i.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/add_HOD"</script>')

    else:
        pwd = str(random.randint(00000000, 99999999))
        obj1 = login()
        obj1.username = emailid1
        obj1.password = pwd
        obj1.usertype = "hod"
        obj1.save()

        obj = HOD()
        obj.name = name1
        obj.phone = phonenumber1
        obj.email = emailid1
        obj.pin = pin1
        obj.po = post1
        obj.place = place1
        obj.DEPARTMENT_id = department1
        obj.LOGIN = obj1
        obj.save()

        import smtplib
        s = smtplib.SMTP(host='smtp.gmail.com', port=587)
        s.starttls()
        s.login("collegeevoting.project@gmail.com", "udab ebzh pnjh lkkf")
        msg = MIMEMultipart()  # create a message.........."
        msg['From'] = "collegeevoting.project@gmail.com"
        msg['To'] = emailid1
        msg['Subject'] = "Your Password "
        body = "Your Password is:- - " + str(pwd)
        msg.attach(MIMEText(body, 'plain'))
        s.send_message(msg)

        return HttpResponse('<script>alert("added");window.location="/view_HOD"</script>')


def view_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW HOD"
    data = HOD.objects.all()
    return render(request, 'admin/HOD_Management(View).html', {"data": data})


def edit_hod(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "EDIT HOD"
    data1 = HOD.objects.get(id=id)
    data = department.objects.all()
    return render(request, 'admin/edit_hod.html', {'data': data, 'data1': data1})


def edit_hod_post(request, id):
    name1 = request.POST['textfield']
    phonenumber1 = request.POST['textfield2']
    emailid1 = request.POST['textfield3']
    pin1 = request.POST['textfield4']
    post1 = request.POST['textfield5']
    place1 = request.POST['textfield6']
    department1 = request.POST['select1']

    HOD.objects.filter(id=id).update(name=name1, phone=phonenumber1, email=emailid1, pin=pin1, po=post1, place=place1,
                                     DEPARTMENT=department1)

    return HttpResponse('<script>alert("updated");window.location="/view_HOD"</script>')


def delete_HOD(request, id):
    HOD.objects.get(id=id).delete()

    return HttpResponse('<script>alert("Deleted");window.location="/view_HOD"</script>')


def add_rule(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD RULE"
    return render(request, 'admin/Add_Rule.html')


def add_rule_post(request):
    rule1 = request.POST['textfield']
    i = rule.objects.filter(rule=rule1)
    if i.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/add_rule"</script>')

    else:
        obj = rule()
        obj.rule = rule1
        obj.save()

    return HttpResponse('<script>alert("Added");window.location="/view_rule"</script>')


def view_rule(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW RULE"
    data = rule.objects.all()
    return render(request, 'admin/View_Rule.html', {"data": data})


def delete_rule(request, id):
    rule.objects.get(id=id).delete()

    return HttpResponse('<script>alert("Deleted");window.location="/view_rule"</script>')


def add_post(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD POST"
    return render(request, 'admin/Add_Post.html')


def add_post_post(request):
    post1 = request.POST['textfield']
    details1 = request.POST['textfield2']
    data = post.objects.filter(postname=post1)
    if data.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/add_post"</script>')

    else:
        obj = post()
        obj.postname = post1
        obj.details = details1
        obj.save()

    return HttpResponse('<script>alert("added");window.location="/view_post"</script>')


def view_post(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW POST"
    data = post.objects.all()
    return render(request, 'admin/View_Post.html', {"data": data})


def edit_post(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    data = post.objects.get(id=id)
    return render(request, 'admin/edit_post.html', {"data": data})


def edit_post_post(request, id):
    post1 = request.POST['textfield']
    details1 = request.POST['textfield2']

    post.objects.filter(id=id).update(postname=post1, details=details1)

    return HttpResponse('<script>alert("updated");window.location="/view_post"</script>')


def delete_post(request, id):
    post.objects.get(id=id).delete()

    return HttpResponse('<script>alert("Deleted");window.location="/view_post"</script>')


def add_election(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD ELECTION"
    rdate = datetime.datetime.now().strftime("%Y-%m-%d")
    return render(request, 'admin/Manage_Election(Add).html',{"rdate":rdate})




def add_election_post(request):
    date1 = request.POST['textfield']
    starttime1 = request.POST['textfield2']
    endtime1 = request.POST['textfield3']
    applicationstarttime1 = request.POST['textfield4']
    applicationendtime1 = request.POST['textfield5']
    publish_time = request.POST['textfield7']



    resultpublishingdate1 = request.POST['textfield6']
    election.objects.filter().update(status = 'completed')

    i = election.objects.filter(date=date1, start_date=starttime1, end_date=endtime1)
    if i.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/add_election"</script>')
    else:
        obj = election()
        obj.date = date1
        obj.start_date = starttime1
        obj.end_date = endtime1
        obj.status = 'ongoing'
        obj.application_start = applicationstarttime1
        obj.application_enddate = applicationendtime1
        obj.result_publishing_date = resultpublishingdate1
        obj.result_publishing_time = publish_time
        obj.save()

    return HttpResponse('<script>alert("Added");window.location="/view_election"</script>')

def view_election(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW ELECTION"
    data = election.objects.all()
    return render(request, 'admin/Manage_election(view).html', {"data": data})


def edit_election(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    data = election.objects.get(id=id)
    return render(request, 'admin/edit_election.html', {"data": data})


def edit_election_post(request, id):
    date1 = request.POST['textfield']
    starttime1 = request.POST['textfield2']
    endtime1 = request.POST['textfield3']
    applicationstarttime1 = request.POST['textfield4']
    applicationendtime1 = request.POST['textfield5']
    resultpublishingdate1 = request.POST['textfield6']

    election.objects.filter(id=id).update(date=date1, start_date=starttime1, end_date=endtime1,
                                          application_start=applicationstarttime1,
                                          application_enddate=applicationendtime1,
                                          result_publishing_date=resultpublishingdate1)

    return HttpResponse('<script>alert("updated");window.location="/view_election"</script>')


def delete_election(request, id):
    election.objects.get(id=id).delete()
    return HttpResponse('<script>alert("Deleted");window.location="/view_election"</script>')


def view_candidates(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW CANDIDATES"
    data = candidate.objects.filter(status="pending")
    return render(request, 'admin/Viewandverifycandidate(view).html', {"data": data})


def approve_candidates(request, id):
    return render(request,"admin/send_reason.html",{"id":id})

def approve_candidate_post(request,id):
    res=request.POST['res']
    candidate.objects.filter(id=id).update(status="Approved")
    lg = candidate.objects.get(id=id).STUDENT.LOGIN_id
    candidate.objects.filter(id=id).update(reason=res)
    login.objects.filter(id=lg).update(usertype="candidate")
    return HttpResponse('<script>alert("Approved");window.location="/view_candidates"</script>')

def reject_candidates(request, id):
    return render(request,"admin/send_reason_reject.html",{"id":id})

def reject_candidate_post(request,id):
    res=request.POST['res']
    candidate.objects.filter(id=id).update(status="Rejected")
    candidate.objects.filter(id=id).update(reason=res)
    return HttpResponse('<script>alert("Rejected");window.location="/view_candidates"</script>')

def send_reply_HOD(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "SEND REPLY"
    return render(request, 'HOD/send_Reply.html', {"id": id})


def send_reply_HOD_post(request, id):
    reply = request.POST['t']
    complaint.objects.filter(id=id).update(reply=reply, reply_date=datetime.datetime.now().date())
    return HttpResponse('<script>alert("Reply sucessfull");window.location="/view_complaintandreply_HOD"</script>')


def view_verifiedcandidates(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW VERIFIED CANDIDATES"
    data = candidate.objects.filter(status="approved")
    return render(request, 'admin/View_VerifiedCandidates.html', {"data": data})


def view_result(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW RESULT"
    data = result.objects.all()
    return render(request, 'admin/View_Result.html', {"data": data})


def change_password(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "CHANGE PASSWORD"
    return render(request, 'admin/Change_Password.html')


def change_password_post(request):
    currentpassword1 = request.POST['textfield']
    newpassword1 = request.POST['textfield2']
    confirmpassword1 = request.POST['textfield3']
    res = login.objects.filter(password=currentpassword1, id=request.session['lid'])
    print(res,"oo",request.session['lid'])
    if res.exists():
        if newpassword1 == confirmpassword1:
            login.objects.filter(id=request.session['lid']).update(password=newpassword1)
            return HttpResponse('<script>alert("SUCCESSFULL");window.location="/admin_home"</script>')
        return HttpResponse('<script>alert("MISMATCH");window.location="/change_password"</script>')
    return HttpResponse('<script>alert("NOT FOUND");window.location="/change_password"</script>')


def view_complaint(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW COMPLAINT"
    data = complaint.objects.all()
    return render(request, 'admin/View_Complaint.html', {"data": data})


def view_review(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW REVIEW"
    data = review.objects.all()
    return render(request, 'admin/View_Review.html', {"data": data})


def add_staff(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD STAFF"
    res = HOD.objects.all()
    return render(request, 'admin/Assign_Staff(Add).html', {"id": id, "data": res})


def add_staff_post(request, id):
    HOD1 = request.POST['ele']
    i = assign.objects.filter(HOD_id=HOD1, ELECTION_id=id)
    if i.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/add_staff"</script>')

    else:
        obj = assign()
        obj.HOD_id = HOD1
        obj.ELECTION_id = id
        obj.save()

    return HttpResponse('<script>alert("added");window.location="/view_staff/' + str(id) + '"</script>')


def view_staff(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW STAFF"
    request.session['iid'] = id
    data = assign.objects.filter(ELECTION=id)
    return render(request, 'admin/Assign_Staff(View).html', {"data": data})


def edit_staff(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "EDIT STAFF"
    data = assign.objects.all()
    return render(request, 'admin/view_staff.html', {"data": data})


def edit_staff_post(request, id):
    HOD1 = request.POST['textfield']
    election1 = request.POST['textfield2']

    assign.objects.filter(id=id).update(HOD=HOD1, ELECTION=election1)

    return HttpResponse('<script>alert("updated");window.location="/view_staff"</script>')


def delete_staff(request, id):
    iid = request.session['iid']
    assign.objects.get(id=id).delete()
    return HttpResponse('<script>alert("Deleted");window.location="/view_staff/' + str(iid) + '"</script>')


def add_batch(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD BATCH"
    return render(request, 'admin/add_batch.html',{'r':range(2022,int(datetime.datetime.now().year)+1)})


def add_batch_post(request):
    startdate1 = request.POST['textfield']
    enddate1 = request.POST['textfield2']
    i = batch.objects.filter(start_year=startdate1, end_year=enddate1)
    if i.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/add_batch"</script>')

    else:
        obj = batch()
        obj.start_year = startdate1
        obj.end_year = enddate1
        obj.save()

    return HttpResponse('<script>alert("added");window.location="/view_batch"</script>')


def view_batch(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW BATCH"
    data = batch.objects.all()
    return render(request, 'admin/View_Batch.html', {"data": data})


def edit_batch(request, id):
    request.session['head'] = "EDIT BATCH"
    data = batch.objects.get(id=id)
    return render(request, 'admin/edit_batch.html', {"data": data,'r':range(2022,int(datetime.datetime.now().year)+1)})


def edit_batch_post(request, id):
    startdate1 = request.POST['textfield']
    enddate1 = request.POST['textfield2']

    batch.objects.filter(id=id).update(start_year=startdate1, end_year=enddate1)

    return HttpResponse('<script>alert("updated");window.location="/view_batch"</script>')


def delete_batch(request, id):
    batch.objects.get(id=id).delete()
    return HttpResponse('<script>alert("Deleted");window.location="/view_batch"</script>')


####################################################################################################

def HOD_home(request):
    request.session['head'] = ""

    return render(request, 'HOD/index.html')


def view_election_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW ELECTION"
    data = election.objects.all()
    return render(request, 'HOD/view_election.html', {"data": data})


def view_candidates_HOD(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW CANDIDATES"
    data = candidate.objects.filter(ELECTION=id, status="approved")
    return render(request, 'HOD/view_candidates.html', {"data": data})


def add_student_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "ADD STUDENT"
    bat = batch.objects.all()
    crse = course.objects.all()
    return render(request, 'HOD/add_student.html', {"data": bat, "data1": crse})


def add_student_post(request):
    name1 = request.POST['textfield']
    addmisionnumber1 = request.POST['textfield2']
    em = request.POST['textfield3']
    phonenumber1 = request.POST['textfield4']
    pin1 = request.POST['textfield5']
    post1 = request.POST['textfield6']
    sem1 = request.POST['sem']
    course1 = request.POST['course']
    batch1 = request.POST['batch']
    p = request.FILES['f']
    fs = FileSystemStorage()
    d = datetime.datetime.now().strftime("%Y%m%d%H%M%S")
    fs.save(r"C:\Users\fasee\PycharmProjects\College_Evoting\evoting_app\static\photos\\"+d+'.jpg',p)
    path = '/static/photos/'+d+'.jpg'
    i = student.objects.filter(name=name1, reg_no=addmisionnumber1, phone=phonenumber1, email=em)
    if i.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/add_student_HOD"</script>')

    else:

        pas = str (random.randint(000000, 999999))
        obj = login()
        obj.username = em
        obj.password = pas
        obj.usertype = "student"
        obj.save()

        ob = student()
        ob.name = name1
        ob.reg_no = addmisionnumber1
        ob.phone = phonenumber1
        ob.email = em
        ob.pin = pin1
        ob.po = post1
        ob.sem = sem1
        ob.photo = path
        ob.COURSE_id = course1
        ob.BATCH_id = batch1
        ob.LOGIN = obj
        ob.save()

        import smtplib
        s = smtplib.SMTP(host='smtp.gmail.com', port=587)
        s.starttls()
        s.login("collegeevoting.project@gmail.com", "udab ebzh pnjh lkkf")
        msg = MIMEMultipart()  # create a message.........."
        msg['From'] = "collegeevoting.project@gmail.com"
        msg['To'] = em
        msg['Subject'] = "Your Password "
        body = "Your Password is:- - " + str(pas)
        msg.attach(MIMEText(body, 'plain'))
        s.send_message(msg)

    return HttpResponse('<script>alert("added");window.location="/view_verified_student_HOD"</script>')


def edit_student_HOD(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "EDIT STUDENT"
    data = student.objects.get(id=id)
    crse = course.objects.all()
    btchg = batch.objects.all()
    return render(request, 'HOD/edit_stud.html', {"data": data, "d1": crse, "d2": btchg})


def edit_student_HOD_post(request, id):
    name1 = request.POST['textfield']
    addmisionnumber1 = request.POST['textfield2']
    em = request.POST['textfield3']
    phonenumber1 = request.POST['textfield4']
    pin1 = request.POST['textfield5']
    post1 = request.POST['textfield6']
    sem1 = request.POST['sem']
    course1 = request.POST['course']
    batch1 = request.POST['batch']
    if 'f' in request.FILES:
        p = request.FILES['f']
        fs = FileSystemStorage()
        d = datetime.datetime.now().strftime("%Y%m%d%H%M%S")
        fs.save(r"C:\Users\fasee\PycharmProjects\College_Evoting\evoting_app\static\photos\\" + d + '.jpg', p)
        path = '/static/photos/' + d + '.jpg'
        student.objects.filter(id=id).update(photo = path)

    student.objects.filter(id=id).update(name=name1, reg_no=addmisionnumber1, email=em, phone=phonenumber1, pin=pin1,
                                         po=post1, sem=sem1, COURSE_id=course1, BATCH_id=batch1)

    return HttpResponse('<script>alert("updated");window.location="/view_verified_student_HOD"</script>')


def delete_student_HOD(request, id):
    student.objects.get(id=id).delete()
    return HttpResponse('<script>alert("Deleted");window.location="/view_verified_student_HOD"</script>')


def view_verified_student_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW VERFIED STUDENT"
    data = student.objects.all()
    return render(request, 'HOD/view_student.html', {"data": data})


def view_result_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW RESULT"
    data = result.objects.all()
    return render(request, 'HOD/view_result.html', {"data": data})


def view_complaintandreply_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW COMPLAINT AND REPLY"
    data = complaint.objects.all()
    return render(request, 'HOD/view_complaint_and_reply.html', {"data": data})


def send_reply_HOD(request, id):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "SEND REPLY"
    return render(request, 'HOD/send_Reply.html', {"id": id})


def send_reply_HOD_post(request, id):
    reply = request.POST['t']
    complaint.objects.filter(id=id).update(reply=reply, reply_date=datetime.datetime.now().date())
    return HttpResponse('<script>alert("Reply sucessfull");window.location="/view_complaintandreply_HOD"</script>')


def change_password_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "CHANGE PASSWORD"
    return render(request, 'HOD/change_password.html')


def change_password_HOD_post(request):
    currentpassword1 = request.POST['textfield']
    newpassword1 = request.POST['textfield2']
    confirmpassword1 = request.POST['textfield3']
    res = login.objects.filter(password=currentpassword1, id=request.session['lid'])
    if res.exists():
        if newpassword1 == confirmpassword1:
            login.objects.filter(id=request.session['lid']).update(password=newpassword1)
            return HttpResponse('<script>alert("SUCCESSFULL");window.location="/HOD_home"</script>')
        return HttpResponse('<script>alert("MISMATCH");window.location="/change_password_HOD"</script>')
    return HttpResponse('<script>alert("NOT FOUND");window.location="/change_password_HOD"</script>')


def view_assigned_election_HOD(request):
    if request.session['lin'] != "lg":
        return HttpResponse('<script>alert("login failed");window.location="/"</script>')
    request.session['head'] = "VIEW ASSIGNED ELECTION"
    data = assign.objects.filter(HOD__LOGIN=request.session['lid'])
    return render(request, 'HOD/view_assigned_election.html', {"data": data})


##################################student################################################################################################

def and_login(request):
    username = request.POST['uname']
    password = request.POST['password']
    print(username, password)
    res = login.objects.filter(username=username, password=password)
    if res.exists():
        res = res[0]
        return JsonResponse({"status": "ok", "lid": res.id, "type": res.usertype})
    return JsonResponse({"status": "no"})


def student_election(request):
    res = election.objects.all()
    print(res,"oooo")
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "date": i.date,
            "start_date": i.start_date,
            "end_date": i.end_date,
            "application_start_date": i.application_start,
            "application_end_date": i.application_enddate,
            "result_publishing_date": i.result_publishing_date,
        })
    return JsonResponse({"status": "ok", "data": ar})


def student_view_post(request):
    res = post.objects.all()
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "pname": i.postname,
            "details": i.details,
        })
    return JsonResponse({"status": "ok", "data": ar})


def student_view_rule(request):
    res = rule.objects.all()
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "rule": i.rule,
        })

    return JsonResponse({"status": "ok", "data": ar})


def student_apply_candidate(request):
    pid = request.POST['pid']
    eid = request.POST['eid']
    ld = request.POST['lid']
    i = candidate.objects.filter(STUDENT=student.objects.get(LOGIN=ld))
    if i.exists():
        return HttpResponse('<script>alert("Already Added");window.location="/student_apply_candidate"</script>')

    else:
        obj = candidate()
        obj.POST_id = pid
        obj.ELECTION_id = eid
        obj.STUDENT = student.objects.get(LOGIN=ld)
        obj.status = "pending"
        obj.applying_date = datetime.datetime.now().strftime("%Y-%m-%d")
        obj.reason = "pending"
        obj.save()
    return JsonResponse({"status": "ok"})


def student_view_candidates(request):
    res = candidate.objects.all()
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "status": i.status,
            "applying_date": i.applying_date,
            "reason": i.reason,
            "post_name": i.POST.postname,
            "details": i.POST.details,
            "name": i.STUDENT.name,
            "phone": i.STUDENT.phone,
            "sem": i.STUDENT.sem,
            "email": i.STUDENT.email,
            "course_name": i.STUDENT.COURSE.coursename,
        })
    return JsonResponse({"status": "ok", "data": ar})


def student_view_own_candidate(request):
    lid = request.POST['lid']
    res = candidate.objects.filter(STUDENT__LOGIN=lid)
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "status": i.status,
            "applying_date": i.applying_date,
            "reason": i.reason,
            "post_name": i.POST.postname,
            "details": i.POST.details,
        })
    return JsonResponse({"status": "ok", "data": ar})


def student_view_result(request):

    # try:

        with open(compiled_contract_path) as file:
            contract_json = json.load(file)  # load contract info as JSON
            contract_abi = contract_json['abi']  # fetch contract's abi - necessary to call its functions

        contract = web3.eth.contract(address=deployed_contract_address, abi=contract_abi)
        blocknumber = web3.eth.get_block_number()
        ar = []
        e = election.objects.filter(result_publishing_date__lte=datetime.datetime.now().date()).order_by('-id')[0]


        post_ = post.objects.filter()
        for i in post_:
            print(i.id,"sfresrew")
            # Get the top candidates based on votes
            top_candidates = result.objects.filter(ELECTION=e.id, CANDIDATE__POST=i.id).order_by('-result')[:2]
            print(top_candidates)

            if top_candidates:
                winner = top_candidates[0]  # Candidate with the highest votes
                print(winner.CANDIDATE.STUDENT.name)

                if len(top_candidates) > 1:
                    lead = int(winner.result) - int(top_candidates[1].result)  # Vote difference
                    ar.append({
                        "id": i.id,
                        "date": e.date,
                        "post_name": i.postname,
                        "name": winner.CANDIDATE.STUDENT.name,
                        "sem": winner.CANDIDATE.STUDENT.sem,
                        "course_name": winner.CANDIDATE.STUDENT.COURSE.coursename,
                        "result": winner.result,
                        "lead": lead,
                    })
                    print(f"Winner: {winner.CANDIDATE}, Votes: {winner.result}, Lead: {lead}")

                else:
                    lead = 0  # Only one candidate, so no lead
                    print(f"Winner: {winner.CANDIDATE}, Votes: {winner.result}, Lead: {lead}")
            else:
                try:
                    c = candidate.objects.get(ELECTION=e, POST=i)
                    ar.append({
                        "id": c.id,
                        "date": c.ELECTION.date,
                        "post_name": i.postname,
                        "name":c.STUDENT.name,
                        "sem": c.STUDENT.sem,
                        "course_name": c.STUDENT.COURSE.coursename,
                        "result": "No Oposition",
                        "lead": "No Oposition",
                    })
                except Exception as e:
                    print(e,"errorrrr")
                    pass



        return JsonResponse({"status": "ok", "data": ar})

    # except Exception as e:
    #     print("er4ewre4rewrew",e)
    #     return JsonResponse({"status": "ok", "data": []})



def student_send_review(request):
    rev = request.POST['rev']
    ld = request.POST['lid']
    obj = review()
    obj.date = datetime.datetime.now().strftime("%Y-%m-%d")
    obj.review = rev
    obj.STUDENT = student.objects.get(LOGIN=ld)
    obj.save()
    return JsonResponse({"status": "ok"})


def student_send_complaint(request):
    cm = request.POST['com']
    ld = request.POST['lid']
    obj = complaint()
    obj.date = datetime.datetime.now().strftime("%Y-%m-%d")
    obj.complaint = cm
    obj.reply = "pending"
    obj.reply_date = "pending"
    obj.STUDENT = student.objects.get(LOGIN=ld)
    obj.save()
    return JsonResponse({"status": "ok"})


def student_change_password(request):
    lid = request.POST['lid']
    cp = request.POST['crnt']
    np = request.POST['newwp']
    cfp = request.POST['confrmp']
    res = login.objects.filter(password=cp, id=lid)
    if res.exists():
        if np == cfp:
            login.objects.filter(id=lid).update(password=np)
            return JsonResponse({"status": "ok"})
        return JsonResponse({"status": "mismatch"})
    return JsonResponse({"status": "no"})


def student_view_reply(request):
    lid = request.POST['lid']
    res = complaint.objects.filter(STUDENT__LOGIN=lid)
    ar = []
    for i in res:
        ar.append({
            "date": i.date,
            "complaint": i.complaint,
            "reply": i.reply,
            "reply_date": i.reply_date,
        })
    return JsonResponse({"status": "ok", "data": ar})


##################################candidate################################################################################################


def candidate_view_student(request):
    res = student.objects.all()
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "name": i.name,
            "phone": i.phone,
            "email": i.email,
            "course_name": i.COURSE.coursename,
            "department_name": i.COURSE.DEPARTMENT.name,
            "start_year": i.BATCH.start_year,
            "end_year": i.BATCH.end_year,
        })
    print(ar, "fdhjjjjjjj")
    return JsonResponse({"status": "ok", "data": ar})


def candidate_view_other_candidates(request):
    lid = request.POST['lid']
    res = candidate.objects.filter(STUDENT__LOGIN=lid)
    if res.exists():
        cnd = res[0].POST_id
        res = candidate.objects.filter(~Q(STUDENT__LOGIN=lid), Q(POST_id=cnd))
        ar = []
        for i in res:
            ar.append({
                "id": i.id,
                "post_name": i.POST.postname,
                "details": i.POST.details,
                "name": i.STUDENT.name,
                "phone": i.STUDENT.phone,
                "sem": i.STUDENT.sem,
                "email": i.STUDENT.email,
                "course_name": i.STUDENT.COURSE.coursename,
            })
        return JsonResponse({"status": "ok", "data": ar})
    else:
        pass


def candidate_view_result(request):
    lid = request.POST['lid']
    re = candidate.objects.filter(STUDENT__LOGIN=lid)
    if re.exists():
        eid = re[0].POST_id
        res = result.objects.filter(POST=eid)
        ar = []
        for i in res:
            ar.append({
                "id": i.id,
                "date": i.ELECTION.date,
                "result": i.result,
            })
        return JsonResponse({"status": "ok", "data": ar})
    else:
        pass


def candidate_change_password(request):
    lid = request.POST['lid']
    cp = request.POST['crnt']
    np = request.POST['newwp']
    cfp = request.POST['confrmp']
    res = login.objects.filter(password=cp, id=lid)
    if res.exists():
        if np == cfp:
            login.objects.filter(id=lid).update(password=np)
            return JsonResponse({"status": "ok"})
        return JsonResponse({"status": "mismatch"})
    return JsonResponse({"status": "no"})

def candidate_send_review(request):
    rev = request.POST['rev']
    ld = request.POST['lid']
    obj = review()
    obj.date = datetime.datetime.now().strftime("%Y-%m-%d")
    obj.review = rev
    obj.CANDIDATE = candidate.objects.get(LOGIN=ld)
    obj.save()
    return JsonResponse({"status": "ok"})

def candidate_send_complaint(request):
    cm = request.POST['com']
    ld = request.POST['lid']
    obj = complaint()
    obj.date = datetime.datetime.now().strftime("%Y-%m-%d")
    obj.complaint = cm
    obj.reply = "pending"
    obj.reply_date = "pending"
    obj.CANDIDATE = candidate.objects.get(LOGIN=ld)
    obj.save()
    return JsonResponse({"status": "ok"})

def candidate_view_reply(request):
    lid = request.POST['lid']
    res = complaint.objects.filter(CANDIDATE__LOGIN=lid)
    ar = []
    for i in res:
        ar.append({
            "date": i.date,
            "complaint": i.complaint,
            "reply": i.reply,
            "reply_date": i.reply_date,
        })
    return JsonResponse({"status": "ok", "data": ar})

def forgot_password(request):
    em = request.POST['email']
    print(em)
    pwd = login.objects.get(username=em).password
    import smtplib
    s = smtplib.SMTP(host='smtp.gmail.com', port=587)
    s.starttls()
    s.login("collegeevoting.project@gmail.com", "udab ebzh pnjh lkkf")
    msg = MIMEMultipart()  # create a message.........."
    msg['From'] = "collegeevoting.project@gmail.com"
    msg['To'] = em
    msg['Subject'] = "Your Password "
    body = "Your Password is:- - " + str(pwd)
    msg.attach(MIMEText(body, 'plain'))
    s.send_message(msg)

    return JsonResponse({"status": "ok"})


##################################voting################################################################################################

def email_voting(request):
    return render(request, 'voting/email_voting.html')


def voting_home(request):
    request.session['head'] = ""

    return render(request, 'voting/voting_home.html')


def election_voting(request):
    res = election.objects.all()
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "date": i.date,
            "application_start_date": i.application_start,
            "application_end_date": i.application_enddate,
            "start_date": i.start_date,
            "end_date": i.end_date,
            "result_publishing_date": i.result_publishing_date,
        })
    return JsonResponse({"status": "ok", "data": ar})


def post_voting(request):
    res = post.objects.all()
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "date": i.ELECTION.date,
            "pname": i.postname,
            "details": i.details,
        })
    return JsonResponse({"status": "ok", "data": ar})


def candidate_voting(request):
    res = candidate.objects.all()
    ar = []
    for i in res:
        ar.append({
            "id": i.id,
            "post_name": i.POST.postname,
            "details": i.POST.details,
            "name": i.STUDENT.name,
        })
    return JsonResponse({"status": "ok", "data": ar})



def voting(request):
    return render(request, "Voting.html")
def votingpost(request):
    e = request.POST['textfield']
    if vote.objects.filter(CANDIDATE__ELECTION=request.session['eid'],USER__reg_no=e).exists():
        return HttpResponse('<script>alert("Already voted.....");window.location ="/"</script>')

    election_instance = election.objects.get(id=request.session['eid'])
    election_year = election_instance.date.split('-')[0]
    eligible_batches = batch.objects.filter(start_year=election_year) | batch.objects.filter(end_year=election_year)
    q = student.objects.filter(reg_no=e,BATCH__in=eligible_batches)
    if q.exists():
        request.session['uid'] = student.objects.get(id=q[0].id).id
        print(request.session['uid'])
        request.session['sem'] = student.objects.get(id=q[0].id).sem
        request.session['crse'] = student.objects.get(id=q[0].id).COURSE.id

        if vote.objects.filter(USER=request.session['uid'],CANDIDATE__ELECTION=request.session['eid']).exists():
            return HttpResponse('<script>alert("Already voted");window.location ="/"</script>')

        p = random.randint(1111,9999)
        print(p)
        request.session['otp'] = p
        oobj = otp()
        oobj.USER_id = request.session['uid']
        oobj.otp =  p
        import datetime
        oobj.date = datetime.datetime.now().date()
        oobj.save()
        try:
            gmail = smtplib.SMTP('smtp.gmail.com', 587)

            gmail.ehlo()

            gmail.starttls()

            gmail.login('collegeevoting.otp@gmail.com', 'hbyu dirb dptw dyey')

        except Exception as e1:
            print("Couldn't setup email!!" + str(e1))

        msg = MIMEText("Your OTP is : " + str(p))

        msg['Subject'] = 'Verification'

        msg['To'] = student.objects.filter(reg_no=e)[0].email

        msg['From'] = 'collegeevoting.otp@gmail.com'

        try:

            gmail.send_message(msg)

        except Exception as e1:

            print("COULDN'T SEND EMAIL", str(e1))

        return HttpResponse('<script>alert("Send successfull");window.location ="/otp#home"</script>')
    else:
        return HttpResponse('<script>alert("Admission number does not exist");window.location ="/"</script>')

def otp1(request):
    return render(request, "OTP.html")
def otppost(request):
    otp = request.POST['textfield']
    if str(request.session['otp'])== otp :
        request.session['pcount'] = 0
        return HttpResponse('<script>alert("Start your voting");window.location ="/votingpage#home"</script>')
    else:
        return HttpResponse('<script>alert("Invalid OTP");window.location ="/otp#home"</script>')


def votingpage(request):

    try:
        p = post.objects.all()[request.session['pcount']]
        c = candidate.objects.filter(ELECTION=request.session['eid'], status='approved', POST=p.id)
        if c.count()==1:
            request.session['pcount'] = int(request.session['pcount']) + 1
            return redirect('/votingpage#home')
        if c.count() == 0:
            request.session['pcount'] = int(request.session['pcount']) + 1
            return redirect('/votingpage#home')
        else:
            return render(request, "candidates.html",{"data":c,"p":p.postname})
    except Exception as e:
        print(e,"oioo")
        return HttpResponse('<script>alert("your voting finished");window.location ="/"</script>')

def votes(request,id):
    c = 0
    r2 = result.objects.filter(CANDIDATE_id =id)
    if r2.exists():
        r24 = int(r2[0].result)+1
        r2.update(result=r24)
    else:
        r = result()
        r.CANDIDATE_id =id
        r.ELECTION_id = request.session['eid']
        r.result = 1
        r.save()
    request.session['pcount']=int(request.session['pcount'])+1
    try:
        vo = vote()
        vo.USER_id = request.session['uid']
        vo.CANDIDATE_id = id
        vo.time = datetime.datetime.now().strftime("%H:%M")
        vo.date = datetime.datetime.now().strftime("%Y-%m-%d")
        vo.save()

        with open(compiled_contract_path) as file:
            contract_json = json.load(file)  # load contract info as JSON
            contract_abi = contract_json['abi']  # fetch contract's abi - necessary to call its functions

        contract = web3.eth.contract(address=deployed_contract_address, abi=contract_abi)
        blocknumber = web3.eth.get_block_number()
        message2 = contract.functions.addrecords(blocknumber + 1, str(id), str( request.session['uid']), str(datetime.datetime.now().strftime("%H:%M")),20).transact({"from": web3.eth.accounts[0]})


    except Exception as e:
        vo = vote()
        vo.USER_id = request.session['uid']
        vo.CANDIDATE_id = id
        vo.time = datetime.datetime.now().strftime("%H:%M")
        vo.date = datetime.datetime.now().strftime("%Y-%m-%d")
        vo.save()
    return HttpResponse('<script>alert("saved successful");window.location ="/votingpage#home"</script>')


def nota1(request):
    c = 0
    p = post.objects.all()[request.session['pcount']]
    request.session['pcount'] = int(request.session['pcount']) + 1
    n = nota()
    n.USER_id = request.session['uid']
    n.ELECTION_id = request.session['eid']
    n.POST_id = p.id
    n.save()
    return HttpResponse('<script>alert("saved successful");window.location ="/votingpage#home"</script>')


def election_more(request,id):
    request.session['head'] = "MORE INFO"
    data = nota.objects.filter(ELECTION=id).count()
    # Get the election year
    election_instance = election.objects.get(id=id)
    election_year = election_instance.date.split('-')[0]  # Extract the year

    # Filter batches where the start or end year matches the election year
    eligible_batches = batch.objects.filter(start_year=election_year) | batch.objects.filter(end_year=election_year)

    # Count students who belong to the filtered batches
    student_count = student.objects.filter(BATCH__in=eligible_batches).count()

    v = vote.objects.filter(CANDIDATE__ELECTION=id).count()
    return render(request,"admin/Election_more.html",{"data":data,"data2":student_count,"data3":v})