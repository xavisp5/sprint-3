USE transactions;

/*
-- NIVELL 1
-- Exercici 1

La teva tasca és dissenyar i crear una taula anomenada "credit_card" que emmagatzemi detalls crucials sobre les targetes de crèdit.
La nova taula ha de ser capaç d'identificar de manera única cada targeta i establir una relació adequada amb les altres dues taules ("transaction" i "company").
Després de crear la taula serà necessari que ingressis la informació del document denominat "dades_introduir_credit".
Recorda mostrar el diagrama i realitzar una breu descripció d'aquest.


INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2938', 'TR301950312213576817638661', '5424465566813633', '3257', '984', '10/30/22');

-- describe credit_card;
-- DROP TABLE IF EXISTS credit_card;


CREATE TABLE credit_card (
  id varchar(15) primary key,
  iban varchar(100) NOT NULL,
  pan varchar(255) NOT NULL,
  pin varchar(4) NOT NULL,
  cvv varchar(4) NOT NULL,
  expiring_date varchar(20) NOT NULL
  );
  


-- describe transaction;


 


-- establir la relació entre la taula credit card i transaction

ALTER TABLE transaction
ADD CONSTRAINT fk_transaction_credit_card
FOREIGN KEY (credit_card_id)
REFERENCES credit_card(id);

*/



-- Exercici 2


/*
update credit_card
set iban = "TR323456312213576817699999"
where id = "CcU-2938";



ALTER TABLE credit_card
modify pin varchar(4) null,
modify expiring_date varchar(20) null

;


select * from credit_card
where id = "CcU-2938";

*/


-- Exercici 3

/*

insert into credit_card (id, iban, pan, pin, cvv, expiring_date)
values ('CcU-9999', '000000000000000000000000', '0000000000000000', '0000', '000', '01/01/00');


update credit_card
set iban = null, pin = null, cvv = null, expiring_date = null
where id = "CcU-9999";


SELECT * FROM credit_card
WHERE id = "CcU-9999";




insert into company (id, company_name, phone, email, country, website)
values ('b-9999', null, null, null, null, null);

select * from company where id = 'b-9999';


insert into transaction (id, credit_card_id, company_id, user_id, lat, longitude, amount, declined)
values ('108B1D1D-5B23-A76C-55EF-C568E49A99DD', 'CcU-9999', 'b-9999', 9999, 829.999, -117.999, 111.11, 0);


select * from transaction
where credit_card_id = 'CcU-9999';

*/


-- Exercici 4

/*
alter table credit_card
drop column pan;

select * from credit_card;
*/



-- NIVELL 2

-- Exercici 1
-- Elimina de la taula transaction el registre amb ID 000447FE-B650-4DCF-85DE-C7ED0EE1CAAD de la base de dades.

/*
delete from transaction where id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';
select * from transaction where id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';
*/


-- Exercici 2
/*
La secció de màrqueting desitja tenir accés a informació específica per a realitzar anàlisi i estratègies efectives.
S'ha sol·licitat crear una vista que proporcioni detalls clau sobre les companyies i les seves transaccions.
Serà necessària que creïs una vista anomenada VistaMarketing que contingui la següent informació:
Nom de la companyia. Telèfon de contacte. País de residència. Mitjana de compra realitzat per cada companyia.
Presenta la vista creada, ordenant les dades de major a menor mitjana de compra.


select c.company_name AS "Empresa", c.phone AS "Telèfon", c.country AS "País", avg(t.amount) AS "Mitjana de compra"
from company c
left join transaction t
on c.id = t.company_id
group by c.id
order by avg(t.amount) DESC
;

select * from transactions.vistamarketing;


*/


-- Exercici 3
-- Filtra la vista VistaMarketing per a mostrar només les companyies que tenen el seu país de residència en "Germany"
-- select * from vistamarketing where País = "Germany";



-- NIVELL 3
-- Exercici 1
-- La setmana vinent tindràs una nova reunió amb els gerents de màrqueting.
-- Un company del teu equip va realitzar modificacions en la base de dades, però no recorda com les va realitzar.
-- Et demana que l'ajudis a deixar els comandos executats per a obtenir el següent diagrama:
-- Passos a seguir:
/*
1- COMPANY: eliminar la columna ‘website’
2- Crear i omplir la taula DATA USER
3- Enllaçar DATA USER amb TRANSACTION (1-N)
4- TRANSACTION: canviar tipus data de ‘credit_card_id’ a varchar(20)
5- CREDIT CARD:
5.1. canviar tipus data de ‘id’ a varchar(15)
5.2. eliminar pan (ja està fet)
5.3. canviar tipus data de ‘iban’ a varchar(50)
5.4. canviar tipus data de ‘cvv’ a INT
5.5. afegir camp ‘fecha_actual’ de tipus DATE
*/

-- select * from company;
/*
ALTER TABLE company
drop column website;


CREATE TABLE IF NOT EXISTS user (
	id CHAR(10) PRIMARY KEY,
	name VARCHAR(100),
	surname VARCHAR(100),
	phone VARCHAR(150),
	email VARCHAR(150),
	birth_date VARCHAR(100),
	country VARCHAR(150),
	city VARCHAR(150),
	postal_code VARCHAR(100),
	address VARCHAR(255)    
);

select * from user;

alter table user
rename to data_user;


alter table data_user
modify id int;

alter table data_user
rename COLUMN email to personal_email;


ALTER TABLE transaction
ADD CONSTRAINT fk_user_transaction
FOREIGN KEY (user_id)
references data_user(id);


SELECT *, t.user_id
FROM transaction t
LEFT JOIN data_user d ON t.user_id = d.id
WHERE d.id IS NULL;

insert into data_user (id)
Values (9999);


select * from data_user
where id=9999;

ALTER TABLE transaction
ADD CONSTRAINT fk_user_transaction
FOREIGN KEY (user_id)
references data_user(id);


alter table credit_card
modify id varchar(20);



alter table transaction
modify credit_card_id varchar(20);


ALTER table credit_card
modify iban varchar(50);


alter table credit_card
modify cvv int;



alter table credit_card
add fecha_actual DATE;

*/

-- Exercici 2
-- L'empresa també us demana crear una vista anomenada "InformeTecnico" que contingui la següent informació:

/*
    ID de la transacció
    Nom de l'usuari/ària
    Cognom de l'usuari/ària
    IBAN de la targeta de crèdit usada.
    Nom de la companyia de la transacció realitzada.
    Assegureu-vos d'incloure informació rellevant de les taules que coneixereu i utilitzeu àlies per canviar de nom columnes segons calgui.

-- Mostra els resultats de la vista, ordena els resultats de forma descendent en funció de la variable ID de transacció.


select t.id AS Transacció, u.name AS Nom_Client, u.surname AS Cognom_Client, u.country AS País_Client, cc.iban AS Iban, co.company_name AS Empresa, t.amount AS Import
from transaction t

left join data_user u
on u.id=t.user_id

left join credit_card cc
on t.credit_card_id=cc.id

left join company co
on co.id=t.company_id

where t.declined=0

ORDER BY t.id DESC
;
*/

select * from transactions.informetecnico
ORDER BY Transacció DESC;
