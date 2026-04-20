-- ==========================================================
-- PROGETTO: SIMULAZIONE DATABASE E TESTING AREA TELCO
-- AUTORE: Antonio Negro
-- DESCRIZIONE: Gestione anagrafiche e servizi SIM con test di integrità
-- ==========================================================

-- 1. CREAZIONE STRUTTURA (DDL)
CREATE TABLE CONTATTI (
  id_contatto number PRIMARY KEY,
  nome varchar2(50),
  scadenza_sim date,
  tariffa_mensile number(10,2)
  );
  
CREATE TABLE SIM (
  id_sim number PRIMARY KEY,
  numero_tel varchar2(15),
  id_proprietario number -- Collegamento a CONTATTI.id_contatto
  );
  
-- 2. POPOLAMENTO DATI (DML)  
INSERT INTO CONTATTI (id_contatto, nome, scadenza_sim, tariffa_mensile) VALUES (101, 'Luca', TO_DATE('15-MAY-2025','DD-MON-YYYY'), 12.50);
INSERT INTO CONTATTI (id_contatto, nome, scadenza_sim, tariffa_mensile) VALUES (102, 'Marta', TO_DATE('20-DEC-2024','DD-MON-YYYY'), 7.99);
INSERT INTO CONTATTI (id_contatto, nome, scadenza_sim, tariffa_mensile) VALUES (103, 'Riccardo', TO_DATE('01-JAN-2026','DD-MON-YYYY'), 15.00);
INSERT INTO CONTATTI (id_contatto, nome, scadenza_sim, tariffa_mensile) VALUES (104, 'Paolo', TO_DATE('02-JAN-2026', 'DD-MON-YYYY'), 12.00);
   
INSERT INTO SIM (id_sim, numero_tel, id_proprietario) VALUES (1, '3331122333', 101);
INSERT INTO SIM (id_sim, numero_tel, id_proprietario) VALUES (2, '3404455666', 102);
INSERT INTO SIM (id_sim, numero_tel, id_proprietario) VALUES (3, '3339988777', 101);
INSERT INTO SIM (id_sim, numero_tel, id_proprietario) VALUES (4, '3330000000', 999);
-- Nota: Riccardo (103) e Paolo (104) non hanno una SIM associata per testare le LEFT JOIN 

-- 3. TEST E REPORTISTICA (DQL)

-- Verifica incrociata Clienti/SIM (Individuazione clienti senza servizio)
SELECT c.nome, s.numero_tel
FROM CONTATTI c
LEFT JOIN SIM s ON c.id_contatto = s.id_proprietario;

-- Analisi finanziaria: Totale incassi per anno di scadenza (filtro su somme > 10€) in ordine decrescente
SELECT TO_CHAR(scadenza_sim, 'YYYY') AS "Anno", 
       SUM(tariffa_mensile) AS "Totale_Incasso",
       COUNT(id_contatto) AS "Num_Clienti"
FROM CONTATTI
GROUP BY TO_CHAR(scadenza_sim, 'YYYY')
HAVING SUM(tariffa_mensile) > 10
ORDER BY "Totale_Incasso" DESC;