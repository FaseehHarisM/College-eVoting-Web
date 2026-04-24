"""College_Evoting URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/2.0/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path

from evoting_app import views

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', views.logins),
    path('login_post', views.login_post),
    path('logout', views.logout),
    path('forgot_password_web', views.forgot_password_web),
    path('forgot_password_web_post', views.forgot_password_web_post),
    path('admin_home', views.admin_home),
    path('add_department', views.add_department),
    path('add_department_post', views.add_department_post),
    path('view_department', views.view_department),
    path('delete_department/<id>', views.delete_department),
    path('add_course', views.add_course),
    path('add_course_post',views.add_course_post),
    path('view_course', views.view_course),
    path('edit_course/<id>', views.edit_course),
    path('edit_course_post/<id>', views.edit_course_post),
    path('delete_course/<id>', views.delete_course),
    path('add_HOD', views.add_HOD),
    path('add_HOD_post', views.add_HOD_post),
    path('view_HOD', views.view_HOD),
    path('edit_HOD/<id>', views.edit_hod),
    path('delete_HOD/<id>', views.delete_HOD),
    path('add_rule', views.add_rule),
    path('add_rule_post', views.add_rule_post),
    path('view_rule', views.view_rule),
    path('edit_hod_post/<id>', views.edit_hod_post),
    path('delete_rule/<id>', views.delete_rule),
    path('add_post', views.add_post),
    path('add_post_post', views.add_post_post),
    path('view_post', views.view_post),
    path('edit_post/<id>', views.edit_post),
    path('edit_post_post/<id>', views.edit_post_post),
    path('edit_election_post/<id>', views.edit_election_post),
    path('delete_post/<id>', views.delete_post),
    path('add_election', views.add_election),
    path('add_election_post', views.add_election_post),
    path('view_election', views.view_election),
    path('edit_election/<id>', views.edit_election),
    path('delete_election/<id>', views.delete_election),
    path('view_candidates', views.view_candidates),
    path('approve_candidates/<id>', views.approve_candidates),
    path('reject_candidates/<id>', views.reject_candidates),
    path('view_verifiedcandidates', views.view_verifiedcandidates),
    path('view_result', views.view_result),
    path('change_password', views.change_password),
    path('change_password_post', views.change_password_post),
    path('view_complaint', views.view_complaint),
    path('view_review', views.view_review),
    path('add_staff/<id>', views.add_staff),
    path('add_staff_post/<id>', views.add_staff_post),
    path('view_staff/<id>', views.view_staff),
    path('edit_batch_post/<id>', views.edit_batch_post),
    path('edit_staff/<id>', views.edit_staff),
    path('delete_staff/<id>', views.delete_staff),
    path('add_batch', views.add_batch),
    path('view_batch', views.view_batch),
    path('add_batch_post', views.add_batch_post),
    path('edit_batch/<id>', views.edit_batch),
    path('delete_batch/<id>', views.delete_batch),
    path('election_more/<id>', views.election_more),

    ########################################################

    path('HOD_home', views.HOD_home),
    path('view_election_HOD', views.view_election_HOD),
    path('view_candidates_HOD/<id>', views.view_candidates_HOD),
    path('add_student_HOD', views.add_student_HOD),
    path('add_student_post', views.add_student_post),
    path('view_verified_student_HOD', views.view_verified_student_HOD),
    path('edit_student_HOD/<id>', views.edit_student_HOD),
    path('edit_student_HOD_post/<id>', views.edit_student_HOD_post),
    path('delete_student_HOD/<id>', views.delete_student_HOD),
    path('view_result_HOD', views.view_result_HOD),
    path('view_complaintandreply_HOD', views.view_complaintandreply_HOD),
    path('send_reply_HOD/<id>', views.send_reply_HOD),
    path('send_reply_HOD_post/<id>', views.send_reply_HOD_post),
    path('change_password_HOD', views.change_password_HOD),
    path('change_password_HOD_post', views.change_password_HOD_post),
    path('approve_candidate_post/<id>', views.approve_candidate_post),
    path('reject_candidate_post/<id>', views.reject_candidate_post),
    path('view_assigned_election_HOD', views.view_assigned_election_HOD),

    ##################################student################################################################################################

    path('and_login', views.and_login),
    path('student_election', views.student_election),
    path('student_view_post', views.student_view_post),
    path('student_view_rule', views.student_view_rule),
    path('student_apply_candidate', views.student_apply_candidate),
    path('student_view_candidates', views.student_view_candidates),
    path('student_view_own_candidate', views.student_view_own_candidate),
    path('student_view_result', views.student_view_result),
    path('student_send_review', views.student_send_review),
    path('student_send_complaint', views.student_send_complaint),
    path('student_change_password', views.student_change_password),
    path('student_view_reply', views.student_view_reply),

    ##################################candidate################################################################################################


    path('candidate_view_student', views.candidate_view_student),
    path('candidate_view_other_candidates', views.candidate_view_other_candidates),
    path('candidate_view_result', views.candidate_view_result),
    path('candidate_change_password', views.candidate_change_password),
    path('candidate_send_review', views.candidate_send_review),
    path('candidate_send_complaint', views.candidate_send_complaint),
    path('candidate_view_reply', views.candidate_view_reply),
    path('forgot_password', views.forgot_password),

    ##################################voting################################################################################################

    path('email_voting', views.email_voting),
    path('voting_home', views.voting_home),
    path('election_voting', views.election_voting),
    path('post_voting', views.post_voting),
    path('candidate_voting', views.candidate_voting),

    path('voting', views.voting),
    path('votingpost', views.votingpost),
    path('otp', views.otp1),
    path('otppost', views.otppost),
    path('votingpage', views.votingpage),
    path('nota', views.nota1),
    path('vote/<id>', views.votes),

]