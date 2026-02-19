INSERT INTO public.clients (nom, prenom, email, ville, age, segment_client, date_inscription )
SELECT 
    -- liste des noms
    (ARRAY['Martin', 'Bernard', 'Thomas', 'Petit', 'Robert', 'Richard', 'Durand', 'Dubois', 'Moreau', 'Laurent', 
           'Simon', 'Michel', 'Lefebvre', 'Leroy', 'Roux', 'David', 'Bertrand', 'Morel', 'Fournier', 'Girard', 
           'Bonnet', 'Dupont', 'Lambert', 'Fontaine', 'Rousseau', 'Ait-Said', 'Benali', 'Ziani', 'Kaddour', 'Haddad', 
           'Belkacem', 'Muller', 'Schmidt', 'Schneider', 'Meyer', 'Weber', 'Becker', 'Wagner', 'Fischer', 'Schulz',
           'Diaz', 'Gomez', 'Lopez', 'Hernandez', 'Garcia', 'Martinez', 'Perez', 'Sanchez', 'Rodriguez', 'Silva'])
           [floor(random() * 50 + 1)],
    
    -- liste des prenoms
    (ARRAY['Rachid', 'Marie', 'Youssef', 'Chloé', 'Thomas', 'Leila', 'Lucas', 'Sarah', 'Jean', 'Sophie',
           'Nicolas', 'Camille', 'Pierre', 'Emma', 'Julien', 'Léa', 'Benoit', 'Manon', 'Kevin', 'Inès',
           'Mohamed', 'Julie', 'Antoine', 'Amel', 'Guillaume', 'Clara', 'Alexandre', 'Jade', 'Romain', 'Alice',
           'Karim', 'Mélanie', 'Maxime', 'Sonia', 'Florian', 'Anaïs', 'Hugo', 'Myriam', 'Quentin', 'Eva',
           'Imane', 'Arthur', 'Fatima', 'Enzo', 'Nadia', 'Louis', 'Samira', 'Paul', 'Hania', 'Victor'])
           [floor(random() * 50 + 1)],
    
    -- email unique
    'user' || i || '@banque.fr',
    
    -- villes
(ARRAY[
  'Paris','Lyon','Marseille','Lille','Nantes','Bordeaux','Strasbourg','Toulouse',
  'Nice', 'Montpellier','Rennes','Reims','Le Havre','Saint-Étienne','Toulon','Grenoble','Dijon',
  'Angers','Nîmes','Villeurbanne','Clermont-Ferrand','Le Mans','Aix-en-Provence','Brest','Tours',
  'Amiens','Limoges','Annecy','Perpignan','Metz','Besançon','Orléans','Mulhouse','Rouen','Caen',
  'Nancy','Avignon','Poitiers','La Rochelle','Chambéry','Valence','Bayonne','Pau','Albi','Colmar',
  'Vannes','Saint-Malo','Chartres','Ajaccio','Biarritz'])
  [floor(random() * 50 + 1)],
  
    -- age 
    floor(random() * (85 - 18 + 1) + 18)::int,
    
    -- segments
    (ARRAY['Standard', 'Premium', 'VIP', 'Entreprise'])[floor(random() * 4 + 1)],
    
    -- date inscription
    CURRENT_DATE - (random() * 1095)::int
FROM generate_series(1, 1000000) s(i);