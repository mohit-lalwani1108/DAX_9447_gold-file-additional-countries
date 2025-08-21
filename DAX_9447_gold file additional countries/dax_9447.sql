------------------------------------------------------------------------------------------------------------------------------------------------------
--

SELECT * from si_dataops_prod.daas.dax_9447_gold_list_q_1_companies_ml limit 100 ; 

--
------------------------------------------------------------------------------------------------------------------------------------------------------
--

CREATE table daas.dax_9447_gold_file_additional_countrieslogo_url_ml as 
WITH prep AS
(
SELECT DISTINCT 
	 oc.primary_domain, oc.logo_url, oc.company_country
FROM si_dataops_prod.daas.dax_9447_gold_list_q_1_companies_ml ic
INNER JOIN si_dataops_prod.daas.o_cds oc ON ic.`domain` = oc.primary_domain AND oc.company_country = ic.countryCode
WHERE oc.company_country = 'US' AND company_status = 'whitelist' AND ic.`domain` != 'beaconroofingsupply.com' AND oc.logo_url IS NOT NULL 
), 
prep2 AS 
(
SELECT DISTINCT 
	 ic.`domain`
	,oc.company_country AS countryCode
	,CASE WHEN oc.company_country != 'US' THEN ic.name||', '||CASE WHEN lcr.country_code = 'CZ' THEN 'Czech Republic' ELSE lcr.Country END ELSE ic.name END AS name
	,ic.revenue
	,ic.employee_count
	,CASE
		WHEN oc.primary_domain = 'bloominbrands.com'
		THEN "linkedin.com/company/bloomin'√¢‚Ç¨‚Äπ-brands-inc"
		WHEN oc.primary_domain = 'draexlmaier.com' 
		THEN 'linkedin.com/company/dr√É¬§xlmaier-group-deutschland'
		WHEN oc.primary_domain = 'landsend.com'
		THEN "linkedin.com/company/lands'√¢‚Ç¨‚Äπ-end"
		WHEN oc.primary_domain = 'lexin.com'
		THEN 'linkedin.com/company/√§¬π¬ê√§¬ø¬°'
		ELSE ic.li_urCREATE or replace TABLE daas.data_delivery_10998_ml_temp  as 
SELECT T1.* EXCEPT(street1, city, state,  zip) , t2.* EXCEPT(company_id)
from daas.Matched_Frimographics_ML T1
join daas.o_cds_locations T2
on t1.company_id = T2.company_id
;
l 
	 END AS li_url
	,ic.naics
	,p.logo_url AS logo 
	,CASE WHEN st.status IS NULL THEN oc.company_status ELSE st.status END AS status
FROM si_dataops_prod.daas.o_cds oc
INNER JOIN si_dataops_prod.daas.dax_9447_gold_list_q_1_companies_ml ic ON ic.`domain` = oc.primary_domain
LEFT JOIN prep p ON ic.`domain` = p.primary_domain 
LEFT JOIN si_dataops_prod.daas.lookup_country_region lcr ON oc.company_country = lcr.country_code
LEFT JOIN (SELECT DISTINCT `domain`, countryCode, status FROM daas.dax_9447_gold_list_q_1_companies_ml) st ON ic.`domain` = st.`domain` AND oc.company_country = st.countryCode
WHERE ic.`domain` != 'beaconroofingsupply.com' AND oc.company_status IN ('active', 'whitelist') AND ic.countryCode = 'US' AND NULLIF(logo,'') IS NOT NULL 
ORDER BY 1, 2 
) SELECT * FROM prep2 where logo is not null ; 

--
------------------------------------------------------------------------------------------------------------------------------------------------------
--


SELECT * FROM daas.dax_9447_gold_file_additional_countrieslogo_url_ml ; 

--
------------------------------------------------------------------------------------------------------------------------------------------------------
-- Data to be pasted and to be uploaded on the s3 location

 
SELECT * from daas.dax_9447_gold_file_additional_countrieslogo_url_ml 
WHERE
WHERE DOMAIN NOT IN 
( 
	SELECT DISTINCT primary_domain from daas.dax_9908_logo_url_qa_file_20250416_ml 
) 
; 

--
------------------------------------------------------------------------------------------------------------------------------------------------------
--
