CREATE OR REPLACE PROCEDURE etl_process IS

   CURSOR txn_cursor IS
      SELECT * FROM raw_transactions;

   v_amount NUMBER;
   v_date   DATE;

BEGIN
   FOR rec IN txn_cursor LOOP

      -- 🔹 Transform amount (remove $ if exists)
      BEGIN
         v_amount := TO_NUMBER(REPLACE(rec.amount, '$', ''));
      EXCEPTION
         WHEN OTHERS THEN
            v_amount := 0;
      END;

      -- 🔹 Transform date (handle multiple formats)
      BEGIN
         v_date := TO_DATE(rec.txn_date, 'YYYY-MM-DD');
      EXCEPTION
         WHEN OTHERS THEN
            BEGIN
               v_date := TO_DATE(rec.txn_date, 'YYYY/MM/DD');
            EXCEPTION
               WHEN OTHERS THEN
                  v_date := SYSDATE;
            END;
      END;

      -- 🔹 Load into clean table
      INSERT INTO clean_transactions (
         txn_id,
         customer_name,
         amount,
         txn_date
      )
      VALUES (
         rec.txn_id,
         NVL(rec.customer_name, 'UNKNOWN'),
         v_amount,
         v_date
      );

   END LOOP;

   COMMIT;

   DBMS_OUTPUT.PUT_LINE('ETL Process Completed');

END;