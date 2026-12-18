-- ТАБЛИЦА Список библиотек
CREATE TABLE libraries (
    id_library serial PRIMARY KEY,
    name_library character(100) NOT NULL,
    number_of_floors integer NOT NULL,
    date_open date,
    date_close date
);

COMMENT ON TABLE libraries IS 'Список библиотек';
COMMENT ON COLUMN libraries.id_library IS 'ID библиотеки';
COMMENT ON COLUMN libraries.name_library IS 'Название библиотеки';
COMMENT ON COLUMN libraries.number_of_floors IS 'Количество этажей';
COMMENT ON COLUMN libraries.date_open IS 'Дата открытия библиотеки';
COMMENT ON COLUMN libraries.date_close IS 'Дата закрытия библиотеки';

-- ТАБЛИЦА Залы библиотек
CREATE TABLE halls (
    id_hall serial PRIMARY KEY,
    id_library integer NOT NULL REFERENCES libraries(id_library) ON DELETE CASCADE,
    floor integer NOT NULL,
    recommended_staff integer NOT NULL,
    is_closed_access boolean NOT NULL DEFAULT false,
    is_reading_hall boolean NOT NULL DEFAULT false,
    date_open date,
    date_close date,
    number_of_shelves integer NOT NULL
);

COMMENT ON TABLE halls IS 'Залы библиотек';
COMMENT ON COLUMN halls.id_hall IS 'ID зала';
COMMENT ON COLUMN halls.id_library IS 'ID библиотеки';
COMMENT ON COLUMN halls.is_closed_access IS 'Флаг закрытого доступа (открытый/закрытый)';
COMMENT ON COLUMN halls.is_reading_hall IS 'Флаг читального зала (читальный зал/возможна выдача на абонемент)';
COMMENT ON COLUMN halls.date_open IS 'Дата открытия зала';
COMMENT ON COLUMN halls.date_close IS 'Дата закрытия зала';
COMMENT ON COLUMN halls.number_of_shelves IS 'Количество стеллажей';

-- ТАБЛИЦА Справочник категорий читателей
CREATE TABLE reader_categories (
    id_category serial PRIMARY KEY,
    name_category character(50) NOT NULL UNIQUE
);

COMMENT ON TABLE reader_categories IS 'Справочник категорий читателей';
COMMENT ON COLUMN reader_categories.id_category IS 'ID категории читателей';
COMMENT ON COLUMN reader_categories.name_category IS 'Наименование категории';

-- ТАБЛИЦА Стеллажи 
CREATE TABLE shelves (
    id_shelf serial PRIMARY KEY,
    id_hall integer NOT NULL REFERENCES halls(id_hall) ON DELETE CASCADE,
    physical_number integer NOT NULL,
    number_of_shelves integer NOT NULL
);

COMMENT ON TABLE shelves IS 'Стеллажи';
COMMENT ON COLUMN shelves.id_shelf IS 'ID стеллажа';
COMMENT ON COLUMN shelves.id_hall IS 'ID зала';
COMMENT ON COLUMN shelves.physical_number IS 'Физический номер стеллажа в зале';
COMMENT ON COLUMN shelves.number_of_shelves IS 'Количество полок на стеллаже';

-- ТАБЛИЦА Полки
CREATE TABLE shelves_shelves (
    id_shelves_shelf serial PRIMARY KEY,
    id_shelf integer NOT NULL REFERENCES shelves(id_shelf) ON DELETE CASCADE,
    physical_number integer NOT NULL
);

COMMENT ON TABLE shelves_shelves IS 'Полки';
COMMENT ON COLUMN shelves_shelves.id_shelves_shelf IS 'ID полки';
COMMENT ON COLUMN shelves_shelves.id_shelf IS 'ID стеллажа';
COMMENT ON COLUMN shelves_shelves.physical_number IS 'Физический номер полки в зале';

-- ТАБЛИЦА Сотрудники организации
CREATE TABLE employees (
    id_employee serial PRIMARY KEY,
    last_name character(50) NOT NULL,
    first_name character(50) NOT NULL,
    middle_name character(50),
    birth_date date,
    phone character(20),
    email character(100),
    inn character(12) UNIQUE,
    date_hire date NOT NULL,
    date_termination date
);

COMMENT ON TABLE employees IS 'Сотрудники организации';
COMMENT ON COLUMN employees.id_employee IS 'ID сотрудника';
COMMENT ON COLUMN employees.last_name IS 'Фамилия';
COMMENT ON COLUMN employees.first_name IS 'Имя';
COMMENT ON COLUMN employees.middle_name IS 'Отчество';
COMMENT ON COLUMN employees.birth_date IS 'Дата рождения';
COMMENT ON COLUMN employees.phone IS 'Телефон';
COMMENT ON COLUMN employees.email IS 'E-mail';
COMMENT ON COLUMN employees.inn IS 'ИНН';
COMMENT ON COLUMN employees.date_hire IS 'Дата приёма на работу';
COMMENT ON COLUMN employees.date_termination IS 'Дата увольнения';

-- ТАБЛИЦА Доступ категории читателей к закрытым залам 
CREATE TABLE reader_category_hall_access (
    id_access_record serial PRIMARY KEY,
    id_hall integer NOT NULL REFERENCES halls(id_hall) ON DELETE CASCADE,
    id_category integer NOT NULL REFERENCES reader_categories(id_category) ON DELETE CASCADE,
    date_grant date NOT NULL,
    date_expire date,
    id_employee integer REFERENCES employees(id_employee)
);

COMMENT ON TABLE reader_category_hall_access IS 'Доступ категории читателей к закрытым залам';
COMMENT ON COLUMN reader_category_hall_access.id_access_record IS 'ID записи о предоставлении доступа';
COMMENT ON COLUMN reader_category_hall_access.id_hall IS 'ID зала';
COMMENT ON COLUMN reader_category_hall_access.id_category IS 'ID категории читателей';
COMMENT ON COLUMN reader_category_hall_access.date_grant IS 'Дата выдачи доступа';
COMMENT ON COLUMN reader_category_hall_access.date_expire IS 'Дата истечения доступа';
COMMENT ON COLUMN reader_category_hall_access.id_employee IS 'ID сотрудника, которым был выдан доступ';

-- ТАБЛИЦА Список зарегистрированных читателей (характеристическая)
CREATE TABLE readers (
    id_reader serial PRIMARY KEY,
    last_name character(50) NOT NULL,
    first_name character(50) NOT NULL,
    middle_name character(50),
    birth_date date,
    id_library integer NOT NULL REFERENCES libraries(id_library) ON DELETE SET NULL,
    date_registration date NOT NULL
);

COMMENT ON TABLE readers IS 'Список зарегистрированных читателей';
COMMENT ON COLUMN readers.id_reader IS 'ID читателя';
COMMENT ON COLUMN readers.last_name IS 'Фамилия';
COMMENT ON COLUMN readers.first_name IS 'Имя';
COMMENT ON COLUMN readers.middle_name IS 'Отчество';
COMMENT ON COLUMN readers.birth_date IS 'Дата рождения';
COMMENT ON COLUMN readers.id_library IS 'ID библиотеки';
COMMENT ON COLUMN readers.date_registration IS 'Дата регистрации в библиотеке';

-- ТАБЛИЦА Личный доступ читателей к закрытым залам
CREATE TABLE reader_personal_hall_access (
    id_access_record serial PRIMARY KEY,
    id_hall integer NOT NULL REFERENCES halls(id_hall) ON DELETE CASCADE,
    id_reader integer NOT NULL REFERENCES readers(id_reader) ON DELETE CASCADE,
    date_grant date NOT NULL,
    date_expire date,
    id_employee integer REFERENCES employees(id_employee)
);

COMMENT ON TABLE reader_personal_hall_access IS 'Личный доступ читателей к закрытым залам';
COMMENT ON COLUMN reader_personal_hall_access.id_access_record IS 'ID записи о предоставлении доступа';
COMMENT ON COLUMN reader_personal_hall_access.id_hall IS 'ID зала';
COMMENT ON COLUMN reader_personal_hall_access.id_reader IS 'ID читателя';
COMMENT ON COLUMN reader_personal_hall_access.date_grant IS 'Дата выдачи доступа';
COMMENT ON COLUMN reader_personal_hall_access.date_expire IS 'Дата истечения доступа';
COMMENT ON COLUMN reader_personal_hall_access.id_employee IS 'ID сотрудника, которым был выдан доступ';

-- ТАБЛИЦА Категории информационных ресурсов
CREATE TABLE ir_categories (
    id_ir_category serial PRIMARY KEY,
    name_ir_category character(50) NOT NULL UNIQUE
);

COMMENT ON TABLE ir_categories IS 'Категории информационных ресурсов';
COMMENT ON COLUMN ir_categories.id_ir_category IS 'ID категории ресурса';
COMMENT ON COLUMN ir_categories.name_ir_category IS 'Наименование категории';

-- ТАБЛИЦА Издательства
CREATE TABLE publishers (
    id_publisher serial PRIMARY KEY,
    name_publisher character(100) NOT NULL UNIQUE
);

COMMENT ON TABLE publishers IS 'Издательства';
COMMENT ON COLUMN publishers.id_publisher IS 'ID издательства';
COMMENT ON COLUMN publishers.name_publisher IS 'Название издательства';

-- ТАБЛИЦА Авторы
CREATE TABLE authors (
    id_author serial PRIMARY KEY,
    last_name character(50) NOT NULL,
    first_name character(50) NOT NULL,
    middle_name character(50),
    birth_date date
);

COMMENT ON TABLE authors IS 'Авторы';
COMMENT ON COLUMN authors.id_author IS 'ID автора';
COMMENT ON COLUMN authors.last_name IS 'Фамилия автора';
COMMENT ON COLUMN authors.first_name IS 'Имя автора';
COMMENT ON COLUMN authors.middle_name IS 'Отчество';
COMMENT ON COLUMN authors.birth_date IS 'Дата рождения';

-- ТАБЛИЦА Произведение
CREATE TABLE works (
    id_work serial PRIMARY KEY,
    name_work character(200) NOT NULL,
    year_written integer,
    description character(500)
);

COMMENT ON TABLE works IS 'Произведение';
COMMENT ON COLUMN works.id_work IS 'ID произведения';
COMMENT ON COLUMN works.name_work IS 'Название произведения';
COMMENT ON COLUMN works.year_written IS 'Год написания';
COMMENT ON COLUMN works.description IS 'Краткое текстовое описание';

-- ТАБЛИЦА Информационный ресурс
CREATE TABLE information_resources (
    id_ir serial PRIMARY KEY,
    id_work integer NOT NULL REFERENCES works(id_work),
    id_ir_category integer NOT NULL REFERENCES ir_categories(id_ir_category),
    date_publication date,
    number_of_pages integer
);

COMMENT ON TABLE information_resources IS 'Информационный ресурс (супертип)';
COMMENT ON COLUMN information_resources.id_ir IS 'ID информационного ресурса';
COMMENT ON COLUMN information_resources.id_work IS 'ID произведения';
COMMENT ON COLUMN information_resources.id_ir_category IS 'ID категории ресурса';
COMMENT ON COLUMN information_resources.date_publication IS 'Дата публикации';
COMMENT ON COLUMN information_resources.number_of_pages IS 'Количество страниц';

-- ТАБЛИЦА Сопоставление <автор> -- <произведение>
CREATE TABLE author_work_mapping (
    id_author integer NOT NULL REFERENCES authors(id_author),
    id_work integer NOT NULL REFERENCES works(id_work),
    PRIMARY KEY (id_author, id_work)
);

COMMENT ON TABLE author_work_mapping IS 'Сопоставление <автор> -- <произведение>';
COMMENT ON COLUMN author_work_mapping.id_author IS 'ID автора';
COMMENT ON COLUMN author_work_mapping.id_work IS 'ID произведения';

-- ТАБЛИЦА Жанры книг
CREATE TABLE genres (
    id_genre serial PRIMARY KEY,
    name_genre character(50) NOT NULL UNIQUE
);

COMMENT ON TABLE genres IS 'Жанры книг';
COMMENT ON COLUMN genres.id_genre IS 'ID жанра';
COMMENT ON COLUMN genres.name_genre IS 'Наименование жанра';

-- ТАБЛИЦА Книга (подтип ИР)
CREATE TABLE books (
    id_ir integer PRIMARY KEY REFERENCES information_resources(id_ir) ON DELETE CASCADE,
    id_publisher integer NOT NULL REFERENCES publishers(id_publisher),
    isbn character(20) UNIQUE,
    id_genre integer NOT NULL REFERENCES genres(id_genre)
);

COMMENT ON TABLE books IS 'Книга (подтип информационного ресурса)';
COMMENT ON COLUMN books.id_ir IS 'ID информационного ресурса';
COMMENT ON COLUMN books.id_publisher IS 'ID издательства';
COMMENT ON COLUMN books.isbn IS 'Номер ISBN';
COMMENT ON COLUMN books.id_genre IS 'ID жанра';

-- ТАБЛИЦА Журнал (подтип ИР)
CREATE TABLE journals (
    id_ir integer PRIMARY KEY REFERENCES information_resources(id_ir) ON DELETE CASCADE,
    volume_number integer NOT NULL,
    issue_number integer NOT NULL,
    issn character(20) UNIQUE
);

COMMENT ON TABLE journals IS 'Журнал (подтип информационного ресурса)';
COMMENT ON COLUMN journals.id_ir IS 'ID информационного ресурса';
COMMENT ON COLUMN journals.volume_number IS 'Номер тома';
COMMENT ON COLUMN journals.issue_number IS 'Номер выпуска';
COMMENT ON COLUMN journals.issn IS 'Номер ISSN';

-- ТАБЛИЦА Статья (подтип ИР) 
CREATE TABLE articles (
    id_ir integer PRIMARY KEY REFERENCES information_resources(id_ir) ON DELETE CASCADE,
    id_journal integer NOT NULL REFERENCES journals(id_ir),
    start_page integer NOT NULL,
    end_page integer NOT NULL,
    doi character(50) UNIQUE
);

COMMENT ON TABLE articles IS 'Статья (подтип информационного ресурса)';
COMMENT ON COLUMN articles.id_ir IS 'ID информационного ресурса';
COMMENT ON COLUMN articles.id_journal IS 'ID журнала (в котором опубликована статья)';
COMMENT ON COLUMN articles.start_page IS 'Номер начальной страницы';
COMMENT ON COLUMN articles.end_page IS 'Номер конечной страницы';
COMMENT ON COLUMN articles.doi IS 'Номер DOI';

-- ТАБЛИЦА Электронный ресурс (подтип ИР) 
CREATE TABLE electronic_resources (
    id_ir integer PRIMARY KEY REFERENCES information_resources(id_ir) ON DELETE CASCADE,
    file_size_kb integer NOT NULL,
    url character(500) UNIQUE
);

COMMENT ON TABLE electronic_resources IS 'Электронный ресурс (подтип информационного ресурса)';
COMMENT ON COLUMN electronic_resources.id_ir IS 'ID информационного ресурса';
COMMENT ON COLUMN electronic_resources.file_size_kb IS 'Размер файла в килобайтах';
COMMENT ON COLUMN electronic_resources.url IS 'URL для доступа';

-- ТАБЛИЦА Поставки информационных ресурсов 
CREATE TABLE supplies (
    id_supply serial PRIMARY KEY,
    id_ir integer NOT NULL REFERENCES information_resources(id_ir),
    id_hall integer NOT NULL REFERENCES halls(id_hall),
    quantity integer NOT NULL,
    date_formation date NOT NULL,
    date_execution date NOT NULL
);

COMMENT ON TABLE supplies IS 'Поставки информационных ресурсов';
COMMENT ON COLUMN supplies.id_supply IS 'ID поставки';
COMMENT ON COLUMN supplies.id_ir IS 'ID информационного ресурса';
COMMENT ON COLUMN supplies.id_hall IS 'ID зала (в который поставляется ИР)';
COMMENT ON COLUMN supplies.quantity IS 'Размер поставки (количество экземпляров соответствующего ИР в поставке)';
COMMENT ON COLUMN supplies.date_formation IS 'Дата формирования поставки';
COMMENT ON COLUMN supplies.date_execution IS 'Дата выполнения поставки';

-- ТАБЛИЦА Экземпляр Информационного Ресурса
CREATE TABLE ir_copies (
    id_ir_copy serial PRIMARY KEY,
    id_ir integer NOT NULL REFERENCES information_resources(id_ir),
    id_supply integer NOT NULL REFERENCES supplies(id_supply),
    id_shelf_shelf integer NOT NULL REFERENCES shelves_shelves(id_shelves_shelf)
);

COMMENT ON TABLE ir_copies IS 'Экземпляр Информационного Ресурса';
COMMENT ON COLUMN ir_copies.id_ir_copy IS 'ID Экземпляра ИР (номенклатурный номер единицы хранения)';
COMMENT ON COLUMN ir_copies.id_ir IS 'ID информационного ресурса';
COMMENT ON COLUMN ir_copies.id_supply IS 'ID поставки информационного ресурса, в которой был поставлен этот Экземпляр ИР';
COMMENT ON COLUMN ir_copies.id_shelf_shelf IS 'ID полки, на которую при поставке был определен Экземпляр ИР';

-- ТАБЛИЦА Служебное перемещение экземпляра информационного ресурса
CREATE TABLE ir_transfers (
    id_transfer serial PRIMARY KEY,
    id_ir_copy integer NOT NULL REFERENCES ir_copies(id_ir_copy),
    id_shelf_shelf_destination integer NOT NULL REFERENCES shelves_shelves(id_shelves_shelf),
    date_formation date NOT NULL,
    date_execution date NOT NULL,
    id_employee_initiator integer REFERENCES employees(id_employee),
    id_employee_responsible integer REFERENCES employees(id_employee)
);

COMMENT ON TABLE ir_transfers IS 'Служебное перемещение экземпляра информационного ресурса между залами';
COMMENT ON COLUMN ir_transfers.id_transfer IS 'ID перемещения';
COMMENT ON COLUMN ir_transfers.id_ir_copy IS 'ID Экземпляра ИР';
COMMENT ON COLUMN ir_transfers.id_shelf_shelf_destination IS 'ID полки, куда был перемещен Экземпляр ИР';
COMMENT ON COLUMN ir_transfers.date_formation IS 'Дата формирования записи перемещения';
COMMENT ON COLUMN ir_transfers.date_execution IS 'Дата выполнения перемещения';
COMMENT ON COLUMN ir_transfers.id_employee_initiator IS 'ID сотрудника, инициировавшего перемещение';
COMMENT ON COLUMN ir_transfers.id_employee_responsible IS 'ID сотрудника, ответственного за перемещение';

-- ТАБЛИЦА Списание экземпляра информационного ресурса
CREATE TABLE ir_copy_writeoffs (
    id_writeoff serial PRIMARY KEY,
    id_ir_copy integer NOT NULL UNIQUE REFERENCES ir_copies(id_ir_copy),
    date_formation date NOT NULL,
    date_execution date NOT NULL,
    id_employee_initiator integer REFERENCES employees(id_employee),
    id_employee_executor integer REFERENCES employees(id_employee)
);

COMMENT ON TABLE ir_copy_writeoffs IS 'Списание экземпляра информационного ресурса';
COMMENT ON COLUMN ir_copy_writeoffs.id_writeoff IS 'ID списания';
COMMENT ON COLUMN ir_copy_writeoffs.id_ir_copy IS 'ID Экземпляра ИР';
COMMENT ON COLUMN ir_copy_writeoffs.date_formation IS 'Дата формирования записи списания';
COMMENT ON COLUMN ir_copy_writeoffs.date_execution IS 'Дата выполнения списания';
COMMENT ON COLUMN ir_copy_writeoffs.id_employee_initiator IS 'ID сотрудника, инициировавшего списание';
COMMENT ON COLUMN ir_copy_writeoffs.id_employee_executor IS 'ID сотрудника, выполнившего списание';

-- ТАБЛИЦА Выдача экземпляра ИР на абонемент
CREATE TABLE ir_copy_issuance (
    id_issuance serial PRIMARY KEY,
    id_ir_copy integer NOT NULL REFERENCES ir_copies(id_ir_copy),
    id_employee integer NOT NULL REFERENCES employees(id_employee),
    id_reader integer NOT NULL REFERENCES readers(id_reader),
    date_issuance date NOT NULL,
    date_return_deadline date NOT NULL
);

COMMENT ON TABLE ir_copy_issuance IS 'Выдача экземпляра ИР на абонемент';
COMMENT ON COLUMN ir_copy_issuance.id_issuance IS 'ID факта выдачи';
COMMENT ON COLUMN ir_copy_issuance.id_ir_copy IS 'ID Экземпляра ИР';
COMMENT ON COLUMN ir_copy_issuance.id_employee IS 'ID служащего, осуществившего выдачу экземпляра ИР';
COMMENT ON COLUMN ir_copy_issuance.id_reader IS 'ID читателя';
COMMENT ON COLUMN ir_copy_issuance.date_issuance IS 'Дата выдачи';
COMMENT ON COLUMN ir_copy_issuance.date_return_deadline IS 'Дата крайнего срока возврата';

-- ТАБЛИЦА Возврат экземпляра ИР с абонемента
CREATE TABLE ir_copy_returns (
    id_issuance integer PRIMARY KEY REFERENCES ir_copy_issuance(id_issuance),
    id_shelf_shelf_return integer NOT NULL REFERENCES shelves_shelves(id_shelves_shelf),
    id_employee integer NOT NULL REFERENCES employees(id_employee),
    date_return date NOT NULL
);

COMMENT ON TABLE ir_copy_returns IS 'Возврат экземпляра ИР с абонемента';
COMMENT ON COLUMN ir_copy_returns.id_issuance IS 'ID факта выдачи (каждому возврату соответствует факт выдачи экземпляра на абонемент)';
COMMENT ON COLUMN ir_copy_returns.id_shelf_shelf_return IS 'ID полки, на которую был определен при возврате';
COMMENT ON COLUMN ir_copy_returns.id_employee IS 'ID служащего, принявшего возврат экземпляра ИР';
COMMENT ON COLUMN ir_copy_returns.date_return IS 'Дата возврата';

-- ТАБЛИЦА Посещения читателей 
CREATE TABLE reader_visits (
    id_visit serial PRIMARY KEY,
    id_reader integer NOT NULL REFERENCES readers(id_reader),
    id_hall integer NOT NULL REFERENCES halls(id_hall),
    date_visit date NOT NULL
);

COMMENT ON TABLE reader_visits IS 'Посещения читателей';
COMMENT ON COLUMN reader_visits.id_visit IS 'ID посещения';
COMMENT ON COLUMN reader_visits.id_reader IS 'ID читателя';
COMMENT ON COLUMN reader_visits.id_hall IS 'ID зала';
COMMENT ON COLUMN reader_visits.date_visit IS 'Дата посещения';

-- ТАБЛИЦА Утерянные экземпляры ИР
CREATE TABLE lost_ir_copies (
    id_issuance integer PRIMARY KEY REFERENCES ir_copy_issuance(id_issuance),
    date_loss_report date NOT NULL,
    date_penalty_paid date
);

COMMENT ON TABLE lost_ir_copies IS 'Утерянные экземпляры ИР';
COMMENT ON COLUMN lost_ir_copies.id_issuance IS 'ID факта выдачи (каждой утере соответствует факт выдачи экземпляра на абонемент)';
COMMENT ON COLUMN lost_ir_copies.date_loss_report IS 'Дата подачи заявления об утере';
COMMENT ON COLUMN lost_ir_copies.date_penalty_paid IS 'Дата оплаты штрафа';

-- ТАБЛИЦА Назначение читателю некоторой категории читателей

CREATE TABLE reader_category_assignment (
id_assignment serial PRIMARY KEY,
id_reader integer NOT NULL REFERENCES readers(id_reader),
id_category integer NOT NULL REFERENCES reader_categories(id_category),
date_assignment date NOT NULL,
duration_months integer NOT NULL DEFAULT 12,
UNIQUE (id_reader, id_category, date_assignment)
);

COMMENT ON TABLE reader_category_assignment IS 'Назначение читателю некоторой категории читателей';
COMMENT ON COLUMN reader_category_assignment.id_assignment IS 'ID факта назначения';
COMMENT ON COLUMN reader_category_assignment.id_reader IS 'ID читателя';
COMMENT ON COLUMN reader_category_assignment.id_category IS 'ID названия категории';
COMMENT ON COLUMN reader_category_assignment.date_assignment IS 'Дата назначения категории';
COMMENT ON COLUMN reader_category_assignment.duration_months IS 'Срок (количество месяцев), на который назначается категория';

-- ТАБЛИЦА Категории учебных заведений
CREATE TABLE educational_institution_categories (
    id_category serial PRIMARY KEY,
    name_category character(50) NOT NULL UNIQUE
);

COMMENT ON TABLE educational_institution_categories IS 'Категории учебных заведений';
COMMENT ON COLUMN educational_institution_categories.id_category IS 'ID категории';
COMMENT ON COLUMN educational_institution_categories.name_category IS 'Название категории учебного заведения';

-- ТАБЛИЦА Список учебных заведений
CREATE TABLE educational_institutions (
    id_institution serial PRIMARY KEY,
    id_category integer NOT NULL REFERENCES educational_institution_categories(id_category),
    name_institution character(150) NOT NULL
);

COMMENT ON TABLE educational_institutions IS 'Список учебных заведений';
COMMENT ON COLUMN educational_institutions.id_institution IS 'ID учебного заведения';
COMMENT ON COLUMN educational_institutions.id_category IS 'ID категории учебного заведения';
COMMENT ON COLUMN educational_institutions.name_institution IS 'Название учебного заведения';

-- ТАБЛИЦА Факультеты учебных заведений
CREATE TABLE faculties (
    id_faculty serial PRIMARY KEY,
    id_institution integer NOT NULL REFERENCES educational_institutions(id_institution) ON DELETE CASCADE,
    name_faculty character(100) NOT NULL
);

COMMENT ON TABLE faculties IS 'Факультеты учебных заведений';
COMMENT ON COLUMN faculties.id_faculty IS 'ID факультета';
COMMENT ON COLUMN faculties.id_institution IS 'ID учебного заведения';
COMMENT ON COLUMN faculties.name_faculty IS 'Название факультета';

-- ТАБЛИЦА Кафедры факультетов учебных заведений
CREATE TABLE departments (
    id_department serial PRIMARY KEY,
    id_faculty integer NOT NULL REFERENCES faculties(id_faculty) ON DELETE CASCADE,
    name_department character(100) NOT NULL
);

COMMENT ON TABLE departments IS 'Кафедры факультетов учебных заведений';
COMMENT ON COLUMN departments.id_department IS 'ID кафедры';
COMMENT ON COLUMN departments.id_faculty IS 'ID факультета';
COMMENT ON COLUMN departments.name_department IS 'Название кафедры';

-- ТАБЛИЦА Учащийся школы

CREATE TABLE school_students (
    id_reader integer PRIMARY KEY REFERENCES readers(id_reader) ON DELETE CASCADE,
    id_institution integer NOT NULL REFERENCES educational_institutions(id_institution) ON DELETE CASCADE,
    date_admission date NOT NULL,
    class_letter character(1)
);

COMMENT ON TABLE school_students IS 'Учащийся школы';
COMMENT ON COLUMN school_students.id_reader IS 'ID читателя';
COMMENT ON COLUMN school_students.id_institution IS 'ID учебного заведения';
COMMENT ON COLUMN school_students.date_admission IS 'Дата поступления в школу';
COMMENT ON COLUMN school_students.class_letter IS 'Буква класса';



-- ТАБЛИЦА Учащийся вуза/колледжа

CREATE TABLE university_students (
id_reader integer PRIMARY KEY REFERENCES readers(id_reader) ON DELETE CASCADE,
date_admission date NOT NULL,
group_number character(6),
id_department integer REFERENCES departments(id_department)
);

COMMENT ON TABLE university_students IS 'Учащийся вуза/колледжа';
COMMENT ON COLUMN university_students.id_reader IS 'ID читателя';
COMMENT ON COLUMN university_students.date_admission IS 'Дата поступления в учебное заведение';
COMMENT ON COLUMN university_students.group_number IS 'Номер группы';
COMMENT ON COLUMN university_students.id_department IS 'ID кафедры';

-- ТАБЛИЦА Категории научных организаций
CREATE TABLE research_org_categories (
    id_category serial PRIMARY KEY,
    name_category character(100) NOT NULL UNIQUE
);

COMMENT ON TABLE research_org_categories IS 'Категории научных организаций';
COMMENT ON COLUMN research_org_categories.id_category IS 'ID категории научной организации';
COMMENT ON COLUMN research_org_categories.name_category IS 'Название категории научной организации (НИИ, университет, лаборатория)';

-- ТАБЛИЦА Научные организации
CREATE TABLE research_organizations (
    id_organization serial PRIMARY KEY,
    id_category integer NOT NULL REFERENCES research_org_categories(id_category),
    name_organization character(150) NOT NULL
);

COMMENT ON TABLE research_organizations IS 'Научные организации';
COMMENT ON COLUMN research_organizations.id_organization IS 'ID научной организации';
COMMENT ON COLUMN research_organizations.id_category IS 'ID категории научной организации';
COMMENT ON COLUMN research_organizations.name_organization IS 'Название организации';

-- ТАБЛИЦА Ученые степени
CREATE TABLE academic_degrees (
    id_degree serial PRIMARY KEY,
    name_degree character(100) NOT NULL UNIQUE
);

COMMENT ON TABLE academic_degrees IS 'Ученые степени';
COMMENT ON COLUMN academic_degrees.id_degree IS 'ID ученой степени';
COMMENT ON COLUMN academic_degrees.name_degree IS 'Наименование ученой степени';

-- ТАБЛИЦА Области научных интересов
CREATE TABLE research_interest_areas (
    id_area serial PRIMARY KEY,
    name_area character(100) NOT NULL UNIQUE
);

COMMENT ON TABLE research_interest_areas IS 'Области научных интересов';
COMMENT ON COLUMN research_interest_areas.id_area IS 'ID области';
COMMENT ON COLUMN research_interest_areas.name_area IS 'Название области';

CREATE TABLE researchers (
    id_reader integer PRIMARY KEY REFERENCES readers(id_reader) ON DELETE CASCADE,
    id_organization integer NOT NULL REFERENCES research_organizations(id_organization) ON DELETE CASCADE,
    date_joining date NOT NULL,
    id_degree integer REFERENCES academic_degrees(id_degree)
);

COMMENT ON TABLE researchers IS 'Научный работник';
COMMENT ON COLUMN researchers.id_reader IS 'ID читателя';
COMMENT ON COLUMN researchers.id_organization IS 'ID научной организации';
COMMENT ON COLUMN researchers.date_joining IS 'Дата вступления в организацию';
COMMENT ON COLUMN researchers.id_degree IS 'ID ученой степени';

-- ТАБЛИЦА Сопоставление <научный работник> -- <область интересов>
CREATE TABLE researcher_research_interest_mapping (
    id_reader integer NOT NULL REFERENCES researchers(id_reader) ON DELETE CASCADE,
    id_area integer NOT NULL REFERENCES research_interest_areas(id_area) ON DELETE CASCADE,
    PRIMARY KEY (id_reader, id_area)
);

COMMENT ON TABLE researcher_research_interest_mapping IS 'Сопоставление <научный работник> -- <область интересов>';
COMMENT ON COLUMN researcher_research_interest_mapping.id_reader IS 'ID читателя являющегося научным работником';
COMMENT ON COLUMN researcher_research_interest_mapping.id_area IS 'ID области научных интересов';

-- ТАБЛИЦА Вид пенсии
CREATE TABLE pension_types (
    id_pension_type serial PRIMARY KEY,
    name_pension_type character(100) NOT NULL UNIQUE
);

COMMENT ON TABLE pension_types IS 'Вид пенсии';
COMMENT ON COLUMN pension_types.id_pension_type IS 'ID вида пенсии';
COMMENT ON COLUMN pension_types.name_pension_type IS 'Наименование вида пенсии';

-- ТАБЛИЦА Пенсионеры
CREATE TABLE pensioners (
    id_reader integer PRIMARY KEY REFERENCES readers(id_reader) ON DELETE CASCADE,
    date_retirement date NOT NULL,
    id_pension_type integer NOT NULL REFERENCES pension_types(id_pension_type) ON DELETE CASCADE
);

COMMENT ON TABLE pensioners IS 'Пенсионер';
COMMENT ON COLUMN pensioners.id_reader IS 'ID читателя';
COMMENT ON COLUMN pensioners.date_retirement IS 'Дата выхода на пенсию';
COMMENT ON COLUMN pensioners.id_pension_type IS 'ID вида пенсии';


-- ТАБЛИЦА Размеры штрафов для категорий ИР
CREATE TABLE penalty_rates_for_ir_categories (
    id_penalty_record serial PRIMARY KEY,
    id_ir_category integer NOT NULL REFERENCES ir_categories(id_ir_category),
    penalty_amount integer NOT NULL,
    date_penalty_set date NOT NULL
);

COMMENT ON TABLE penalty_rates_for_ir_categories IS 'Размеры штрафов для категорий ИР';
COMMENT ON COLUMN penalty_rates_for_ir_categories.id_penalty_record IS 'ID записи о назначении штрафа для категории';
COMMENT ON COLUMN penalty_rates_for_ir_categories.id_ir_category IS 'ID категории';
COMMENT ON COLUMN penalty_rates_for_ir_categories.penalty_amount IS 'Размер штрафа (в рублях)';
COMMENT ON COLUMN penalty_rates_for_ir_categories.date_penalty_set IS 'Дата назначения штрафа';

-- ТАБЛИЦА Список изменений штрафов для отдельных ИР
CREATE TABLE penalty_rates_for_ir (
    id_penalty_record serial PRIMARY KEY,
    id_ir integer NOT NULL REFERENCES information_resources(id_ir),
    penalty_amount integer NOT NULL,
    date_penalty_set date NOT NULL
);

COMMENT ON TABLE penalty_rates_for_ir IS 'Список изменений штрафов для отдельных ИР';
COMMENT ON COLUMN penalty_rates_for_ir.id_penalty_record IS 'ID записи о назначении штрафа для ИР';
COMMENT ON COLUMN penalty_rates_for_ir.id_ir IS 'ID Информационного Ресурса';
COMMENT ON COLUMN penalty_rates_for_ir.penalty_amount IS 'Размер штрафа (в рублях)';
COMMENT ON COLUMN penalty_rates_for_ir.date_penalty_set IS 'Дата назначения штрафа';

-- ТАБЛИЦА Список отделов организации
CREATE TABLE departments_org (
    id_department serial PRIMARY KEY,
    name_department character(150) NOT NULL UNIQUE,
    date_creation date NOT NULL
);

COMMENT ON TABLE departments_org IS 'Список отделов организации';
COMMENT ON COLUMN departments_org.id_department IS 'ID отдела';
COMMENT ON COLUMN departments_org.name_department IS 'Название отдела';
COMMENT ON COLUMN departments_org.date_creation IS 'Дата создания отдела';

-- ТАБЛИЦА Должности сотрудников библиотеки
CREATE TABLE positions (
    id_position serial PRIMARY KEY,
    name_position character(100) NOT NULL UNIQUE
);

COMMENT ON TABLE positions IS 'Должности сотрудников библиотеки';
COMMENT ON COLUMN positions.id_position IS 'ID должности';
COMMENT ON COLUMN positions.name_position IS 'Название должности';

-- ТАБЛИЦА Назначение сотрудника на должность
CREATE TABLE employee_position_assignment (
    id_assignment serial PRIMARY KEY,
    id_employee integer NOT NULL REFERENCES employees(id_employee),
    id_position integer NOT NULL REFERENCES positions(id_position),
    id_department integer NOT NULL REFERENCES departments_org(id_department),
    date_assignment date NOT NULL,
    date_termination date,
    order_assignment character(20),
    order_termination character(20)
);

COMMENT ON TABLE employee_position_assignment IS 'Назначение сотрудника на должность';
COMMENT ON COLUMN employee_position_assignment.id_assignment IS 'ID назначения';
COMMENT ON COLUMN employee_position_assignment.id_employee IS 'ID сотрудника';
COMMENT ON COLUMN employee_position_assignment.id_position IS 'ID должности';
COMMENT ON COLUMN employee_position_assignment.id_department IS 'ID отдела';
COMMENT ON COLUMN employee_position_assignment.date_assignment IS 'Дата назначения';
COMMENT ON COLUMN employee_position_assignment.date_termination IS 'Дата снятия с должности';
COMMENT ON COLUMN employee_position_assignment.order_assignment IS 'Номер приказа о назначении';
COMMENT ON COLUMN employee_position_assignment.order_termination IS 'Номер приказа о снятии';

-- ТАБЛИЦА Назначение руководителей отделов
CREATE TABLE department_head_assignment (
    id_assignment serial PRIMARY KEY,
    id_employee integer NOT NULL REFERENCES employees(id_employee),
    id_department integer NOT NULL REFERENCES departments_org(id_department),
    date_assignment date NOT NULL,
    date_termination date,
    order_number character(20)
);

COMMENT ON TABLE department_head_assignment IS 'Назначение руководителей отделов';
COMMENT ON COLUMN department_head_assignment.id_assignment IS 'ID записи о назначении';
COMMENT ON COLUMN department_head_assignment.id_employee IS 'ID сотрудника (назначаемого)';
COMMENT ON COLUMN department_head_assignment.id_department IS 'ID отдела';
COMMENT ON COLUMN department_head_assignment.date_assignment IS 'Дата назначения';
COMMENT ON COLUMN department_head_assignment.date_termination IS 'Дата окончания полномочий';
COMMENT ON COLUMN department_head_assignment.order_number IS 'Номер приказа о назначении';

-- ТАБЛИЦА График работы библиотекарей
CREATE TABLE work_shifts (
    id_shift serial PRIMARY KEY,
    name_shift character(50) NOT NULL UNIQUE,
    start_time time NOT NULL,
    end_time time NOT NULL
);

COMMENT ON TABLE work_shifts IS 'График работы библиотекарей';
COMMENT ON COLUMN work_shifts.id_shift IS 'ID смены';
COMMENT ON COLUMN work_shifts.name_shift IS 'Название смены';
COMMENT ON COLUMN work_shifts.start_time IS 'Время начала смены';
COMMENT ON COLUMN work_shifts.end_time IS 'Время конца смены';

-- ТАБЛИЦА Назначение библиотекарей на залы библиотеки 
CREATE TABLE librarian_hall_assignment (
    id_assignment serial PRIMARY KEY,
    id_employee integer NOT NULL REFERENCES employees(id_employee),
    id_hall integer NOT NULL REFERENCES halls(id_hall) ON DELETE CASCADE,
    id_shift integer NOT NULL REFERENCES work_shifts(id_shift),
    date_assignment date NOT NULL,
    date_termination date,
    id_employee_assigner integer REFERENCES employees(id_employee) 
);

COMMENT ON TABLE librarian_hall_assignment IS 'Назначение библиотекарей на залы библиотеки';
COMMENT ON COLUMN librarian_hall_assignment.id_assignment IS 'ID записи о назначении';
COMMENT ON COLUMN librarian_hall_assignment.id_employee IS 'ID сотрудника';
COMMENT ON COLUMN librarian_hall_assignment.id_hall IS 'ID зала';
COMMENT ON COLUMN librarian_hall_assignment.id_shift IS 'ID смены';
COMMENT ON COLUMN librarian_hall_assignment.date_assignment IS 'Дата закрепления за залом';
COMMENT ON COLUMN librarian_hall_assignment.date_termination IS 'Дата окончания закрепления за залом';
COMMENT ON COLUMN librarian_hall_assignment.id_employee_assigner IS 'ID сотрудника, которым назначено закрепление';

-- =====================================================
-- БЛОК ДЕКЛАРАТИВНЫХ ОГРАНИЧЕНИЙ ЦЕЛОСТНОСТИ
-- =====================================================

-- Ограничение: положительные значения количества этажей
ALTER TABLE libraries
ADD CONSTRAINT libraries_floors_gt_zero CHECK (number_of_floors > 0);

-- Ограничение: положительные значения этажа и полок зала
ALTER TABLE halls
ADD CONSTRAINT halls_floor_gt_zero CHECK (floor > 0),
ADD CONSTRAINT halls_shelves_gt_zero CHECK (number_of_shelves > 0);

-- Ограничение: дата закрытия больше даты открытия (библиотеки)
ALTER TABLE libraries
ADD CONSTRAINT libraries_close_gt_open CHECK (date_close IS NULL OR date_close > date_open);

-- Ограничение: дата закрытия больше даты открытия (залы)
ALTER TABLE halls
ADD CONSTRAINT halls_close_gt_open CHECK (date_close IS NULL OR date_close > date_open);

-- Ограничение: положительные значения полок стеллажей
ALTER TABLE shelves
ADD CONSTRAINT shelves_qty_gt_zero CHECK (number_of_shelves > 0);

-- Ограничение: положительные значения поставок
ALTER TABLE supplies
ADD CONSTRAINT supplies_qty_gt_zero CHECK (quantity > 0);

-- Ограничение: дата выполнения >= даты формирования (поставки)
ALTER TABLE supplies
ADD CONSTRAINT supplies_exec_gte_form CHECK (date_execution >= date_formation);

-- Ограничение: дата истечения доступа > даты выдачи (категории читателей)
ALTER TABLE reader_category_hall_access
ADD CONSTRAINT reader_cat_access_expire_gt_grant
CHECK (date_expire IS NULL OR date_expire > date_grant);

-- Ограничение: дата истечения доступа > даты выдачи (личный доступ)
ALTER TABLE reader_personal_hall_access
ADD CONSTRAINT reader_pers_access_expire_gt_grant
CHECK (date_expire IS NULL OR date_expire > date_grant);

-- Ограничение: дата рождения раньше даты регистрации
ALTER TABLE readers
ADD CONSTRAINT readers_birth_lt_registration
CHECK (birth_date IS NULL OR birth_date < date_registration);

-- Ограничение: положительные значения страниц ИР
ALTER TABLE information_resources
ADD CONSTRAINT info_resources_pages_gt_zero CHECK (number_of_pages IS NULL OR number_of_pages > 0);

-- Ограничение: положительные значения объема журнала
ALTER TABLE journals
ADD CONSTRAINT journals_volume_gt_zero CHECK (volume_number > 0);

-- Ограничение: положительные значения выпуска журнала
ALTER TABLE journals
ADD CONSTRAINT journals_issue_gt_zero CHECK (issue_number > 0);

-- Ограничение: положительные значения начальной страницы статьи
ALTER TABLE articles
ADD CONSTRAINT articles_start_page_gt_zero CHECK (start_page > 0);

-- Ограничение: положительные значения конечной страницы статьи
ALTER TABLE articles
ADD CONSTRAINT articles_end_page_gt_zero CHECK (end_page > 0);

-- Ограничение: конечная страница больше начальной
ALTER TABLE articles
ADD CONSTRAINT articles_end_gt_start CHECK (end_page > start_page);

-- Ограничение: положительные значения размера электронного ресурса
ALTER TABLE electronic_resources
ADD CONSTRAINT elec_resources_size_gt_zero CHECK (file_size_kb > 0);

-- Ограничение: положительные значения штрафов для категорий ИР
ALTER TABLE penalty_rates_for_ir_categories
ADD CONSTRAINT penalty_cat_amount_gt_zero CHECK (penalty_amount > 0);

-- Ограничение: положительные значения штрафов для ИР
ALTER TABLE penalty_rates_for_ir
ADD CONSTRAINT penalty_ir_amount_gt_zero CHECK (penalty_amount > 0);

-- Ограничение: дата окончания сотрудника > даты приёма
ALTER TABLE employees
ADD CONSTRAINT employees_term_gt_hire
CHECK (date_termination IS NULL OR date_termination > date_hire);

-- Ограничение: дата окончания должности > даты назначения
ALTER TABLE employee_position_assignment
ADD CONSTRAINT emp_pos_term_gt_assign
CHECK (date_termination IS NULL OR date_termination > date_assignment);

-- Ограничение: дата окончания руководства > даты назначения
ALTER TABLE department_head_assignment
ADD CONSTRAINT dept_head_term_gt_assign
CHECK (date_termination IS NULL OR date_termination > date_assignment);

-- Ограничение: дата окончания назначения на зал > даты начала
ALTER TABLE librarian_hall_assignment
ADD CONSTRAINT libr_hall_term_gt_assign
CHECK (date_termination IS NULL OR date_termination > date_assignment);

-- Ограничение: время окончания смены > времени начала
ALTER TABLE work_shifts
ADD CONSTRAINT work_shifts_end_gt_start CHECK (end_time > start_time);

-- Ограничение: дата возврата ИР > даты выдачи
ALTER TABLE ir_copy_issuance
ADD CONSTRAINT ir_copy_deadline_gt_issuance
CHECK (date_return_deadline > date_issuance);

-- Ограничение: дата выполнения перемещения >= даты формирования
ALTER TABLE ir_transfers
ADD CONSTRAINT ir_transfer_exec_gte_form
CHECK (date_execution >= date_formation);

-- Ограничение: дата выполнения списания >= даты формирования
ALTER TABLE ir_copy_writeoffs
ADD CONSTRAINT ir_writeoff_exec_gte_form
CHECK (date_execution >= date_formation);
