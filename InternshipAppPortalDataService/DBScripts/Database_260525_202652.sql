-- User [User]
create table "public"."user" (
   "oid"  int4  not null,
   "secret_key"  varchar(255),
   "email"  varchar(255),
   "role"  varchar(255),
   "status"  varchar(255),
   "createdat"  timestamp,
   "user_id"  varchar(255),
  primary key ("oid")
);


-- Company [cls10]
create table "public"."company" (
   "oid"  int4  not null,
   "user_toid"  int4,
   "name"  varchar(255),
   "industry"  varchar(255),
   "website"  varchar(255),
   "description"  varchar(255),
  primary key ("oid")
);


-- Admin [cls11]
create table "public"."admin" (
   "oid"  int4  not null,
   "fullname"  varchar(255),
   "permissionlevel"  varchar(255),
   "user_toid"  int4,
  primary key ("oid")
);


-- Notification [cls12]
create table "public"."notification" (
   "oid"  int4  not null,
   "title"  varchar(255),
   "message"  varchar(255),
   "type"  varchar(255),
   "isread"  bool,
   "createdat"  timestamp,
   "user_toid"  int4,
  primary key ("oid")
);


-- Internship Offer [cls14]
create table "public"."internship_offer" (
   "oid"  int4  not null,
   "title"  varchar(255),
   "description"  varchar(255),
   "location"  varchar(255),
   "deadline"  date,
   "status"  varchar(255),
   "createdat"  timestamp,
   "company_toid"  int4,
  primary key ("oid")
);


-- Application Review [cls15]
create table "public"."application_review" (
   "oid"  int4  not null,
   "decision"  varchar(255),
   "notes"  varchar(255),
   "reviewedat"  timestamp,
  primary key ("oid")
);


-- Application [cls16]
create table "public"."application" (
   "oid"  int4  not null,
   "status"  varchar(255),
   "appliedat"  timestamp,
  primary key ("oid")
);


-- Student [cls17]
create table "public"."student" (
   "oid"  int4  not null,
   "fullname"  varchar(255),
   "studentcode"  varchar(255),
   "degreeprogram"  varchar(255),
   "yearofstudy"  varchar(255),
   "user_toid"  int4,
  primary key ("oid")
);


-- Document [cls9]
create table "public"."document" (
   "oid"  int4  not null,
   "type"  varchar(255),
   "fileurl"  varchar(255),
   "uploadedat"  varchar(255),
  primary key ("oid")
);


-- Student_Application [as12]
alter table "public"."application"  add column  "student_oid"  int4;
alter table "public"."application"   add constraint fk_application_student foreign key ("student_oid") references "public"."student" ("oid");
create index "idx_application_student" on "public"."application"("student_oid");


-- Application Review_Application [as13]
alter table "public"."application"  add column  "application_review_oid"  int4;
alter table "public"."application"   add constraint fk_application_application_rev foreign key ("application_review_oid") references "public"."application_review" ("oid");
create index "idx_application_application_re" on "public"."application"("application_review_oid");


-- Admin_User [as14]
alter table "public"."user"  add column  "admin_oid"  int4;
alter table "public"."user"   add constraint fk_user_admin foreign key ("admin_oid") references "public"."admin" ("oid");
create index "idx_user_admin" on "public"."user"("admin_oid");


-- User_Company [as15]
alter table "public"."company"  add column  "user_oid"  int4;
alter table "public"."company"   add constraint fk_company_user foreign key ("user_oid") references "public"."user" ("oid");
create index "idx_company_user" on "public"."company"("user_oid");


-- Application_Document [as17]
alter table "public"."document"  add column  "application_oid"  int4;
alter table "public"."document"   add constraint fk_document_application foreign key ("application_oid") references "public"."application" ("oid");
create index "idx_document_application" on "public"."document"("application_oid");


-- User_Notification [as18]
alter table "public"."notification"  add column  "user_oid"  int4;
alter table "public"."notification"   add constraint fk_notification_user foreign key ("user_oid") references "public"."user" ("oid");
create index "idx_notification_user" on "public"."notification"("user_oid");


-- User_Student [as19]
alter table "public"."student"  add column  "user_oid"  int4;
alter table "public"."student"   add constraint fk_student_user foreign key ("user_oid") references "public"."user" ("oid");
create index "idx_student_user" on "public"."student"("user_oid");


-- Application_Internship Offer [as20]
alter table "public"."application"  add column  "internship_offer_oid"  int4;
alter table "public"."application"   add constraint fk_application_internship_offe foreign key ("internship_offer_oid") references "public"."internship_offer" ("oid");
create index "idx_application_internship_off" on "public"."application"("internship_offer_oid");


-- Application Review_Company [as21]
alter table "public"."application_review"  add column  "company_oid"  int4;
alter table "public"."application_review"   add constraint fk_application_review_company foreign key ("company_oid") references "public"."company" ("oid");
create index "idx_application_review_company" on "public"."application_review"("company_oid");


-- Notification_Application [as22]
alter table "public"."notification"  add column  "application_oid"  int4;
alter table "public"."notification"   add constraint fk_notification_application foreign key ("application_oid") references "public"."application" ("oid");
create index "idx_notification_application" on "public"."notification"("application_oid");


-- InternshipOfferCompany [rel1]
alter table "public"."internship_offer"  add column  "company_oid"  int4;
alter table "public"."internship_offer"   add constraint fk_internship_offer_company foreign key ("company_oid") references "public"."company" ("oid");
create index "idx_internship_offer_company" on "public"."internship_offer"("company_oid");


-- Company_Internship Offer [as16]
create view "public"."company_view" as
select AL1."oid" as "s_oid", AL2."oid" as "t_oid"
from  "public"."internship_offer" AL1 ,
         "public"."company" AL2 
where AL1."company_toid" = AL2."oid";


