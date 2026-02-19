-- on multiplie les transactions 
INSERT INTO public.transactions (compte_id, montant, type_mouvement, categorie, date_transaction)
SELECT 
    co.compte_id,
    CASE 
        WHEN cl.segment_client = 'VIP' THEN (random() * 500 + 50)::numeric(15,2)
        WHEN cl.segment_client = 'Entreprise' THEN (random() * 2000 + 500)::numeric(15,2)
        ELSE (random() * 100 + 5)::numeric(15,2)
    END,
    'Debit',
    (ARRAY['Alimentation', 'Loisirs', 'Logement', 'Transport', 'Santé'])[floor(random() * 5 + 1)],
    current_date - (random() * 365 * '1 day'::interval)
FROM public.comptes co
JOIN public.clients cl ON co.client_id = cl.client_id
, generate_series(1, 3)
WHERE co.type_compte = 'Courant';

-- on remplit l'épargne (PEL / Livret A)
INSERT INTO public.transactions (compte_id, montant, type_mouvement, categorie, date_transaction)
SELECT 
    co.compte_id,
    (random() * 1000 + 100)::numeric(15,2),
    'Credit',
    'Épargne',
    current_date - (random() * 365 * '1 day'::interval)
FROM public.comptes co
, generate_series(1, 2)
WHERE co.type_compte IN ('PEL', 'Livret A');

