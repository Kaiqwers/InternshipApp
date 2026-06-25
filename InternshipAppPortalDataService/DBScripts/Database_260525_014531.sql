-- Company_Internship Offer [as16]
create view "public"."company_view" as
select AL1."oid" as "s_oid", AL2."oid" as "t_oid"
from  "public"."internship_offer" AL1 ,
         "public"."company" AL2 
where AL1."company_toid" = AL2."oid";


