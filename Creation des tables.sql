-- (Nettoyage)
DROP TABLE IF EXISTS public.transactions CASCADE;
DROP TABLE IF EXISTS public.comptes CASCADE;
DROP TABLE IF EXISTS public.clients CASCADE;

-- Table des Clients
CREATE TABLE public.clients (
    client_id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    ville VARCHAR(100),
    age INT,
    segment_client VARCHAR(50), -- Ex: 'Standard', 'Premium', 'VIP'
    date_inscription DATE DEFAULT CURRENT_DATE
);

-- Table des Comptes
CREATE TABLE public.comptes (
    compte_id SERIAL PRIMARY KEY,
    client_id INT REFERENCES public.clients(client_id) ON DELETE CASCADE,
    type_compte VARCHAR(50) NOT NULL,
    solde_actuel DECIMAL(15, 2) DEFAULT 0.00,
    date_ouverture DATE DEFAULT CURRENT_DATE
);

-- Table des Transactions
CREATE TABLE public.transactions (
    transaction_id SERIAL PRIMARY KEY,
    compte_id INT REFERENCES public.comptes(compte_id) ON DELETE CASCADE,
    montant DECIMAL(15, 2) NOT NULL,
    type_mouvement VARCHAR(20),
    categorie VARCHAR(50),
    date_transaction TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);