-- compte 'Courant'
insert into public.comptes (client_id, type_compte, solde_actuel, date_ouverture)
select 
    client_id, 
    'Courant', 
    (random() * 5000)::decimal(15,2),
    date_inscription + (random() * 5)::int 
from public.clients;

-- un 'Livret A' pour ceux qui ont un ID divisible par 3
insert into public.comptes (client_id, type_compte, solde_actuel, date_ouverture)
select 
    client_id, 
    'Livret A', 
    -- Solde plus élevé pour l'épargne
    (random() * 15000)::decimal(15,2), 
    date_inscription + (random() * 10)::int
from public.clients
where client_id % 3 = 0;

-- un 'PEL' pour les VIP
