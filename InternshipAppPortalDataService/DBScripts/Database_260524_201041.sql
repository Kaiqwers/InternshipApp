-- Company_Internship Offer [as16]
create view "public"."offers_view" as
select AL1."oid" as "s_oid", AL2."oid" as "t_oid"
from  "public"."company" AL1 ,
         "public"."internship_offer" AL2 
where AL2."company_toid" = AL1."oid";


