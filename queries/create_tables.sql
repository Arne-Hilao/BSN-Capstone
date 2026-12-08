--Create tables
IF OBJECT_ID (N'dbo.DimBooks', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.DimBooks
    END

BEGIN
    CREATE TABLE dbo.DimBooks(
        call_number VARCHAR(32) PRIMARY KEY,
        title VARCHAR(64),
        category VARCHAR(32)
    );
END

IF OBJECT_ID (N'dbo.DimSystem', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.DimSystem
    END

BEGIN
    CREATE TABLE dbo.DimSystem(
        system_code VARCHAR(5) PRIMARY KEY,
        system_name VARCHAR(32),
        municipalities INT
    );
END

IF OBJECT_ID (N'dbo.DimBoard', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.DimBoard
    END

BEGIN
    CREATE TABLE dbo.DimBoard(
        board_name VARCHAR(32) PRIMARY KEY,
        local_population INT,
        system_code VARCHAR(5)
    );
END

IF OBJECT_ID (N'dbo.DimDate', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.DimDate
    END

BEGIN
    CREATE TABLE dbo.DimDate(
        full_date DATE PRIMARY KEY,
        calendar_year INT
    );
END

IF OBJECT_ID (N'dbo.FactBookTransactions', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.FactBookTransactions
    END
    
BEGIN
    CREATE TABLE dbo.FactBookTransactions(
        transaction_number INT PRIMARY KEY,
        transaction_date DATE NOT NULL,
        system_code VARCHAR(5) NOT NULL,
        book_call_number VARCHAR(32) NOT NULL,
        book_title VARCHAR(64),
        book_collection VARCHAR(64),
        book_category VARCHAR(64)
    );
END

IF OBJECT_ID (N'dbo.FactBoardFinances', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.FactBoardFinances
    END

BEGIN
    CREATE TABLE dbo.FactBoardFinances(
        municipality VARCHAR(32) NOT NULL,
        financial_year DATE NOT NULL,
        local_appropriation FLOAT,
        direct_payment_revenue FLOAT,
        total_local_appropriation FLOAT,
        provincial_library_operating_grant FLOAT,
        other_government_income FLOAT,
        self_generated_income FLOAT,
        total_cash_receipts FLOAT,
        total_revenue FLOAT,
        local_appropriation_per_capita FLOAT,
        provincial_grant_percentage FLOAT,
        other_government_income_percentage FLOAT,
        self_generated_income_percentage FLOAT,
        direct_pay_staff FLOAT,
        library_resources_expenditure FLOAT,
        administration_expenditures FLOAT,
        board_expenses FLOAT,
        direct_pay_admin FLOAT,
        maintenance_expenditure FLOAT,
        direct_pay_maintenance FLOAT,
        transfer_payments FLOAT,
        total_operating_expenditure FLOAT,
        total_direct_pay_operating_expenditure FLOAT,
        capital_expenditure FLOAT,
        direct_pay_capital_expenditure FLOAT,
        other_expenditures FLOAT,
        total_expenditure FLOAT,
        expenditure_percentage_staff FLOAT,
        expenditure_percentage_library_resources FLOAT,
        operating_expenditure_per_capita FLOAT,
        materials_expenditure_per_capita FLOAT
    );
END

IF OBJECT_ID (N'dbo.FactSysFinances', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.FactSysFinances
    END

BEGIN
    CREATE TABLE dbo.FactSysFinances(
        system_code VARCHAR(5) NOT NULL,
        financial_year DATE NOT NULL,
        local_appropriation FLOAT,
        provincial_grant FLOAT,
        other_government_income FLOAT,
        other_income FLOAT,
        funds_transfer_from_other_boards FLOAT,
        local_appropriation_per_capita FLOAT,
        staffing_expenditure FLOAT,
        materials_expenditure FLOAT,
        board_expenses FLOAT,
        administration_expenditure FLOAT,
        building_maintenance FLOAT,
        transfer_payments FLOAT,
        contract_expenses FLOAT,
        technical_and_network_services FLOAT,
        information_services_expenditure FLOAT,
        delivery_and_communication_expenditure FLOAT,
        program_services_expenditure FLOAT,
        capital_expenses FLOAT,
        resource_sharing_expenditure FLOAT,
        total_expenditure FLOAT,
        operating_expenditure_per_capita FLOAT,
        materials_expenditure_per_capita FLOAT,
        municipality_without_library_board_funding_per_capita FLOAT,
        municipality_with_library_board_funding_per_capita FLOAT,
        library_board_transfer_per_capita FLOAT
    );
END

IF OBJECT_ID (N'dbo.FactBoardOutputs', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.FactBoardOutputs
    END

BEGIN
    CREATE TABLE dbo.FactBoardOutputs(
        municipality VARCHAR(32) NOT NULL,
        local_population INT,
        output_date DATE NOT NULL,
        service_points INT,
        system_code VARCHAR(5),
        school_housed INT,
        hours_open FLOAT,
        employees INT,
        staff_hours_yearly FLOAT,
        fte_staff FLOAT,
        population_per_fte_staff FLOAT,
        volunteers INT,
        volunteer_hours_yearly FLOAT,
        fte_volunteers FLOAT,
        print_items INT,
        print_subscriptions INT,
        non_print_items INT,
        total_physical_collections INT,
        virtual_items INT,
        total_collections INT,
        items_per_capita FLOAT,
        circulation INT,
        circulation_per_capita FLOAT,
        turnover_rate FLOAT,
        ill_borrowed INT,
        ill_lent INT,
        teference_transactions INT,
        exams_proctored INT,
        in_person_visits INT,
        virtual_visits INT,
        in_library_material_use INT,
        programs INT,
        program_participants INT,
        outreach_programs INT,
        outreach_program_participants INT,
        cardholders INT,
        library_area FLOAT,
        workstations INT,
        workstation_sessions INT,
        workstation_hours FLOAT,
        wifi_sessions INT,
        meeting_space_bookings INT,
        electronic_equipment_circulation INT,
        ebooks INT,
        eaudiobooks INT,
        all_other_econtent INT,
        wireless_hotspots_for_loan INT,
        mobile_devices INT,
        total_electronic_equipment_for_loan INT,
        virtual_sessions INT,
        virtual_participants INT,
        total_program_participants INT,
        all_other_econtent_circulation INT,
        ebook_circulation INT,
        eaudiobook_circulation INT,
        digital_literacy_sessions INT,
        digital_literacy_participants INT,
        take_home_sessions INT,
        take_home_session_participants INT,
        total_program_sessions INT,
        informal_technology_assistance_transactions INT,
        total_information_service_transactions INT
    );
END

IF OBJECT_ID (N'dbo.FactSysOutputs', N'U') IS NOT NULL
    BEGIN
        DROP TABLE dbo.FactSysOutputs
    END

BEGIN
    CREATE TABLE dbo.FactSysOutputs(
        system_name VARCHAR(32) NOT NULL,
        output_date DATE NOT NULL,
        system_code VARCHAR(6) NOT NULL,
        member_municipalities INT,
        participating_library_boards INT,
        participating_service_points INT,
        member_school_authorities INT,
        member_shool_libraries INT,
        contracting_school_libraries INT,
        non_member_municipalities INT,
        non_participating_library_boards INT,
        non_participating_service_points INT,
        municipalities_system_is_library_board INT,
        system_operated_service_point_libraries INT,
        book_deposits INT,
        mlis_employees INT,
        mlis_hours_yearly FLOAT,
        mlis_fte FLOAT,
        other_uni_degree_employees INT,
        other_uni_degree_hours_yearly FLOAT,
        other_uni_degree_fte FLOAT,
        library_tech_employees INT,
        library_tech_hours_yearly FLOAT,
        library_tech_fte FLOAT,
        computer_network_technician_employees INT,
        computer_network_technician_hours_yearly FLOAT,
        computer_network_technician_fte FLOAT,
        other_diploma_employees INT,
        other_diploma_hours_yearly FLOAT,
        other_diploma_fte FLOAT,
        other_employees	INT,
        other_hours_yearly FLOAT,
        other_fte FLOAT,
        total_staff INT,
        total_hours FLOAT,
        total_fte FLOAT,
        items_ordered INT,
        items_added INT,
        books_and_materials_allotment FLOAT,
        print_volumes INT,
        print_periodicals INT,
        total_non_print_items INT,
        total_virtual INT,
        total_collections INT,
        monthly_delivery_stops INT,
        delivery_vehicles INT,
        yearly_delivery_stops INT,
        weekly_mileage INT,
        annual_mileage INT,
        ill_borrowed_in_system INT,
        ill_borrowed_in_alberta INT,
        ill_borrowed_out_alberta INT,
        ill_lent_in_system INT,
        ill_lent_in_alberta INT,
        ill_lent_out_alberta INT,
        consulting_services_libraries_visited INT,
        consulting_services_visits INT,
        consulting_services_consulting_sessions INT,
        consulting_services_library_manager_meetings INT,
        programs_sponsored_member_libraries INT,
        programs_attendance INT,
        it_consulting_libraries_visited INT,
        it_consulting_consulting_visits INT,
        it_consulting_consulting_sessions INT,
        helpdesk_tickets_resolved INT,
        visits_to_system_website INT,
        visits_to_catalogue INT
    );
END