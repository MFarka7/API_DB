SELECT t.name,t.email, t."createdAt" , t.role FROM public."user" t
where t.email='leanna2@hotmail.com'; 


SELECT u.name,ba."name" ,ba.number
from public."user" u
join public."BankAccount" ba on u.id =ba."userId" 
where u.email='leanna2@hotmail.com';


--variant 1 vnoreny select
SELECT u.name,
	   ba."name" ,
	   ba.number as SENT_FROM, 
	   t.amount,
	   (select ba2.number from public."BankAccount" ba2 where ba2.id=t."toBankId") as SENT_TO 
from public."user" u
join public."BankAccount" ba on u.id =ba."userId"
join public."Transaction" t on t."fromBankId"= ba.id 
where u.email='leanna2@hotmail.com';


--varianta 2
SELECT u.name,
	   ba."name" ,
	   ba.number as SENT_FROM, 
	   t.amount,
	   ba2."number"  as SENT_TO 
from public."user" u
join public."BankAccount" ba on u.id =ba."userId"
join public."Transaction" t on t."fromBankId"= ba.id
join public."BankAccount" ba2 on ba2.id  =t."toBankId"  
where u.email='leanna2@hotmail.com';







select *
from public."user" u
join public."BankAccount" ba on u.id =ba."userId"
join public."Transaction" t on t."toBankId"= ba.id 
where u.email='judy63@gmail.com';



