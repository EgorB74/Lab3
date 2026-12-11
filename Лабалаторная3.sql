--нарушение целостности данных
ALTER TABLE labs DROP CONSTRAINT fk_labs_department;
INSERT INTO labs (lab_num, lab_name, line_of_activity, head_of_lab, jobs_ammount, equipment_availability, department_num) VALUES
(19009,'Квартира в москва сити','Жить','Д.И.Ректор',1,false,888),
(1, '2', '3', '4', 5, true, 678),
(-103,'Клуб культистов','Культивация','П. Д. Дупсик',12,true,666),
(-102, 'Салон красоты Виктория', 'Зарабатывать деньги подпольно', 'А. Л. Темовна', 5, true, 777),
(-101, 'Прачечная', 'отмывать деньги', 'И. И. Иванов', 2,  false, 444);

--Левое соединение
SELECT * FROM public.departments d
LEFT JOIN public.labs l ON l.department_num = d.department_num

--Правое соединение
SELECT * FROM public.departments d
RIGHT JOIN public.labs l ON l.department_num = d.department_num

--выявление нарушение целостности данных
SELECT l.* 
FROM public.labs l
LEFT JOIN public.departments d ON l.department_num = d.department_num
WHERE d.department_num IS NULL;

--восстановление целостности
DELETE FROM public.labs
WHERE department_num NOT IN (SELECT department_num FROM public.departments);

ALTER TABLE public.labs ADD CONSTRAINT fk_labs_department
FOREIGN KEY (department_num) REFERENCES public.departments(department_num);
