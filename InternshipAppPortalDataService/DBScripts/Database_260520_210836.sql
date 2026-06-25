-- User [User]
create table "public"."user" (
   "oid"  int4  not null,
   "user_id"  varchar(255),
   "secret_key"  varchar(255),
   "email"  varchar(255),
   "role"  varchar(255),
   "status"  varchar(255),
   "createdat"  timestamp,
  primary key ("oid")
);


-- Company [cls10]
create table "public"."company" (
   "oid"  int4  not null,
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
   "yearofstudy"  int4,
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


-- Application Review_Application [as13]
alter table "public"."application"  add column  "application_review_oid"  int4;
alter table "public"."application"   add constraint fk_application_application_rev foreign key ("application_review_oid") references "public"."application_review" ("oid");


-- Admin_User [as14]
alter table "public"."user"  add column  "admin_oid"  int4;
alter table "public"."user"   add constraint fk_user_admin foreign key ("admin_oid") references "public"."admin" ("oid");


-- User_Company [as15]
alter table "public"."company"  add column  "user_oid"  int4;
alter table "public"."company"   add constraint fk_company_user foreign key ("user_oid") references "public"."user" ("oid");


-- Company_Internship Offer [as16]
alter table "public"."internship_offer"  add column  "company_oid"  int4;
alter table "public"."internship_offer"   add constraint fk_internship_offer_company foreign key ("company_oid") references "public"."company" ("oid");


-- Application_Document [as17]
alter table "public"."document"  add column  "application_oid"  int4;
alter table "public"."document"   add constraint fk_document_application foreign key ("application_oid") references "public"."application" ("oid");


-- User_Notification [as18]
alter table "public"."notification"  add column  "user_oid"  int4;
alter table "public"."notification"   add constraint fk_notification_user foreign key ("user_oid") references "public"."user" ("oid");


-- User_Student [as19]
alter table "public"."student"  add column  "user_oid"  int4;
alter table "public"."student"   add constraint fk_student_user foreign key ("user_oid") references "public"."user" ("oid");


-- Application_Internship Offer [as20]
alter table "public"."application"  add column  "internship_offer_oid"  int4;
alter table "public"."application"   add constraint fk_application_internship_offe foreign key ("internship_offer_oid") references "public"."internship_offer" ("oid");


-- Application Review_Company [as21]
alter table "public"."application_review"  add column  "company_oid"  int4;
alter table "public"."application_review"   add constraint fk_application_review_company foreign key ("company_oid") references "public"."company" ("oid");


-- Notification_Application [as22]
alter table "public"."notification"  add column  "application_oid"  int4;
alter table "public"."notification"   add constraint fk_notification_application foreign key ("application_oid") references "public"."application" ("oid");


-- Class Services Mapping
create table "public"."WR_DELETE_HISTORY" (
   "OID"  int4  not null,
   "OBJECT_ID"  varchar(255),
   "CLASS_ID"  varchar(255),
   "DELETED_AT"  timestamp,
  primary key ("OID")
);

create index IDX_WR_CLASS_ID on "public"."WR_DELETE_HISTORY"("CLASS_ID");
create index IDX_WR_OBJECT_ID on "public"."WR_DELETE_HISTORY"("DELETED_AT");


