SET SERVEROUTPUT ON
SET VERIFY OFF

BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER trg_enrollment_max_3_courses'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER trg_course_audit'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER trg_class_audit'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER trg_student_audit'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER trg_grade_audit'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER trg_enrollment_audit'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER trg_instructor_audit'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP FUNCTION Total_cost_for_student'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE Discount'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE print_student_name'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE find_sname'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE grade CASCADE CONSTRAINTS PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE enrollment CASCADE CONSTRAINTS PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE class CASCADE CONSTRAINTS PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE student CASCADE CONSTRAINTS PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE instructor CASCADE CONSTRAINTS PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE course CASCADE CONSTRAINTS PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE Cau1 PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE Cau1Seq'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

CREATE TABLE course (
    courseno NUMBER(8,0) NOT NULL,
    description VARCHAR2(50),
    cost NUMBER(9,2),
    prerequisite NUMBER(8,0),
    createdby VARCHAR2(30) NOT NULL,
    createddate DATE NOT NULL,
    modifiedby VARCHAR2(30) NOT NULL,
    modifieddate DATE NOT NULL,
    CONSTRAINT pk_course PRIMARY KEY (courseno),
    CONSTRAINT fk_course_prerequisite FOREIGN KEY (prerequisite) REFERENCES course(courseno)
);
/

CREATE TABLE instructor (
    instructorid NUMBER(8,0) NOT NULL,
    salutation VARCHAR2(5),
    firstname VARCHAR2(25),
    lastname VARCHAR2(25),
    address VARCHAR2(50),
    phone VARCHAR2(15),
    createdby VARCHAR2(30) NOT NULL,
    createddate DATE NOT NULL,
    modifiedby VARCHAR2(30) NOT NULL,
    modifieddate DATE NOT NULL,
    CONSTRAINT pk_instructor PRIMARY KEY (instructorid)
);
/

CREATE TABLE student (
    studentid NUMBER(8,0) NOT NULL,
    salutation VARCHAR2(5),
    firstname VARCHAR2(25),
    lastname VARCHAR2(25) NOT NULL,
    address VARCHAR2(50),
    phone VARCHAR2(15),
    employer VARCHAR2(50),
    registrationdate DATE NOT NULL,
    createdby VARCHAR2(30) NOT NULL,
    createddate DATE NOT NULL,
    modifiedby VARCHAR2(30) NOT NULL,
    modifieddate DATE NOT NULL,
    CONSTRAINT pk_student PRIMARY KEY (studentid)
);
/

CREATE TABLE class (
    classid NUMBER(8,0) NOT NULL,
    courseno NUMBER(8,0) NOT NULL,
    classno NUMBER(3,0) NOT NULL,
    startdatetime DATE,
    location VARCHAR2(50),
    instructorid NUMBER(8,0) NOT NULL,
    capacity NUMBER(3,0),
    createdby VARCHAR2(30) NOT NULL,
    createddate DATE NOT NULL,
    modifiedby VARCHAR2(30) NOT NULL,
    modifieddate DATE NOT NULL,
    CONSTRAINT pk_class PRIMARY KEY (classid),
    CONSTRAINT fk_class_course FOREIGN KEY (courseno) REFERENCES course(courseno),
    CONSTRAINT fk_class_instructor FOREIGN KEY (instructorid) REFERENCES instructor(instructorid)
);
/

CREATE TABLE enrollment (
    studentid NUMBER(8,0) NOT NULL,
    classid NUMBER(8,0) NOT NULL,
    enrolldate DATE NOT NULL,
    finalgrade NUMBER(3,0),
    registrationdate DATE NOT NULL,
    createdby VARCHAR2(30) NOT NULL,
    createddate DATE NOT NULL,
    modifiedby VARCHAR2(30) NOT NULL,
    modifieddate DATE NOT NULL,
    CONSTRAINT pk_enrollment PRIMARY KEY (studentid, classid),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (studentid) REFERENCES student(studentid),
    CONSTRAINT fk_enrollment_class FOREIGN KEY (classid) REFERENCES class(classid)
);
/

CREATE TABLE grade (
    studentid NUMBER(8,0) NOT NULL,
    classid NUMBER(8,0) NOT NULL,
    grade NUMBER(3) NOT NULL,
    comments VARCHAR2(2000),
    createdby VARCHAR2(30) NOT NULL,
    createddate DATE NOT NULL,
    modifiedby VARCHAR2(30) NOT NULL,
    modifieddate DATE NOT NULL,
    CONSTRAINT pk_grade PRIMARY KEY (studentid, classid),
    CONSTRAINT fk_grade_student FOREIGN KEY (studentid) REFERENCES student(studentid),
    CONSTRAINT fk_grade_class FOREIGN KEY (classid) REFERENCES class(classid)
);
/

CREATE TABLE Cau1 (
    ID NUMBER,
    NAME VARCHAR2(20)
);
/

CREATE SEQUENCE Cau1Seq
START WITH 1
INCREMENT BY 5
NOCACHE;
/

INSERT INTO course VALUES (10, 'Tổng quan DP', 1000000, NULL, USER, SYSDATE, USER, SYSDATE);
INSERT INTO course VALUES (20, 'Nhập môn máy tính', 1500000, NULL, USER, SYSDATE, USER, SYSDATE);
INSERT INTO course VALUES (30, 'Cơ sở dữ liệu', 2000000, 20, USER, SYSDATE, USER, SYSDATE);
INSERT INTO course VALUES (40, 'Lập trình PL/SQL', 2500000, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO course VALUES (50, 'Mạng máy tính', 1800000, 20, USER, SYSDATE, USER, SYSDATE);

INSERT INTO instructor VALUES (1, 'ThS', 'An', 'Nguyễn', 'Hà Nội', '0901000001', USER, SYSDATE, USER, SYSDATE);
INSERT INTO instructor VALUES (2, 'ThS', 'Bình', 'Trần', 'Đà Nẵng', '0901000002', USER, SYSDATE, USER, SYSDATE);
INSERT INTO instructor VALUES (3, 'TS', 'Chi', 'Lê', 'TP.HCM', '0901000003', USER, SYSDATE, USER, SYSDATE);

INSERT INTO student VALUES (1, 'Mr', 'Nam', 'Nguyễn', 'Hà Nội', '0911111111', 'Công ty Ánh Dương', SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO student VALUES (2, 'Ms', 'Lan', 'Trần', 'Hải Phòng', '0911111112', 'Công ty Biển Xanh', SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO student VALUES (3, 'Mr', 'Minh', 'Lê', 'Đà Nẵng', '0911111113', 'Công ty Sao Việt', SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO student VALUES (4, 'Ms', 'Hoa', 'Phạm', 'Huế', '0911111114', 'Công ty Hồng Hà', SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO student VALUES (5, 'Mr', 'Tuấn', 'Hoàng', 'Quảng Nam', '0911111115', 'Công ty Mặt Trời', SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO student VALUES (6, 'Ms', 'Hạnh', 'Vũ', 'Nghệ An', '0911111116', 'Công ty Tre Việt', SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO student VALUES (7, 'Mr', 'Phúc', 'Đỗ', 'Bắc Ninh', '0911111117', 'Công ty Sông Hồng', SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO student VALUES (8, 'Ms', 'Mai', 'Bùi', 'Nam Định', '0911111118', 'Công ty Hoa Sen', SYSDATE, USER, SYSDATE, USER, SYSDATE);

BEGIN
    FOR i IN 9..20 LOOP
        INSERT INTO student
        VALUES (
            i,
            'Mr',
            'Sinh viên ' || i,
            'Nguyễn',
            'Địa chỉ sinh viên ' || i,
            '0999999' || LPAD(i, 3, '0'),
            'Công ty Việt Nam',
            SYSDATE,
            USER,
            SYSDATE,
            USER,
            SYSDATE
        );
    END LOOP;
END;
/

INSERT INTO class VALUES (101, 10, 1, TO_DATE('01/04/2026 08:00','DD/MM/YYYY HH24:MI'), 'Phòng A1', 1, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO class VALUES (102, 10, 2, TO_DATE('02/04/2026 08:00','DD/MM/YYYY HH24:MI'), 'Phòng A2', 1, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO class VALUES (201, 20, 1, TO_DATE('03/04/2026 08:00','DD/MM/YYYY HH24:MI'), 'Phòng B1', 2, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO class VALUES (202, 20, 2, TO_DATE('04/04/2026 08:00','DD/MM/YYYY HH24:MI'), 'Phòng B2', 2, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO class VALUES (301, 30, 1, TO_DATE('05/04/2026 08:00','DD/MM/YYYY HH24:MI'), 'Phòng C1', 3, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO class VALUES (401, 40, 1, TO_DATE('06/04/2026 08:00','DD/MM/YYYY HH24:MI'), 'Phòng D1', 3, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO class VALUES (501, 50, 1, TO_DATE('07/04/2026 08:00','DD/MM/YYYY HH24:MI'), 'Phòng E1', 1, 30, USER, SYSDATE, USER, SYSDATE);

INSERT INTO enrollment VALUES (1, 101, SYSDATE, 85, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (1, 201, SYSDATE, 90, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (1, 301, SYSDATE, 88, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (2, 101, SYSDATE, 70, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (2, 201, SYSDATE, 75, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (3, 201, SYSDATE, 95, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (3, 301, SYSDATE, 82, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (4, 102, SYSDATE, 60, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (5, 201, SYSDATE, 68, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (6, 401, SYSDATE, 92, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (7, 501, SYSDATE, 77, SYSDATE, USER, SYSDATE, USER, SYSDATE);
INSERT INTO enrollment VALUES (8, 201, SYSDATE, 80, SYSDATE, USER, SYSDATE, USER, SYSDATE);

BEGIN
    FOR i IN 9..20 LOOP
        INSERT INTO enrollment
        VALUES (i, 202, SYSDATE, 80, SYSDATE, USER, SYSDATE, USER, SYSDATE);
    END LOOP;
END;
/

INSERT INTO grade VALUES (1, 101, 85, 'Học tốt', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (1, 201, 90, 'Tiếp thu nhanh', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (1, 301, 88, 'Làm bài đầy đủ', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (2, 101, 70, 'Cần cố gắng thêm', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (2, 201, 75, 'Tiến bộ ổn', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (3, 201, 95, 'Rất xuất sắc', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (3, 301, 82, 'Nắm bài tốt', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (4, 102, 60, 'Cần chăm hơn', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (5, 201, 68, 'Cần luyện tập thêm', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (6, 401, 92, 'Rất tốt', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (7, 501, 77, 'Khá tốt', USER, SYSDATE, USER, SYSDATE);
INSERT INTO grade VALUES (8, 201, 80, 'Ổn định', USER, SYSDATE, USER, SYSDATE);

COMMIT;
/

DECLARE
    v_name VARCHAR2(100);
    v_id NUMBER;
    v_rollback_id NUMBER;
BEGIN
    SELECT studentid, SUBSTR(TRIM(lastname || ' ' || NVL(firstname, '')),1,20)
    INTO v_id, v_name
    FROM (
        SELECT s.studentid, s.lastname, s.firstname, COUNT(e.classid) cnt
        FROM student s
        JOIN enrollment e ON s.studentid = e.studentid
        GROUP BY s.studentid, s.lastname, s.firstname
        ORDER BY cnt DESC, s.studentid
    )
    WHERE ROWNUM = 1;

    INSERT INTO Cau1(ID, NAME) VALUES (Cau1Seq.NEXTVAL, v_name);
    SAVEPOINT A;

    SELECT studentid, SUBSTR(TRIM(lastname || ' ' || NVL(firstname, '')),1,20)
    INTO v_id, v_name
    FROM (
        SELECT s.studentid, s.lastname, s.firstname, COUNT(e.classid) cnt
        FROM student s
        JOIN enrollment e ON s.studentid = e.studentid
        GROUP BY s.studentid, s.lastname, s.firstname
        ORDER BY cnt ASC, s.studentid
    )
    WHERE ROWNUM = 1;

    INSERT INTO Cau1(ID, NAME) VALUES (Cau1Seq.NEXTVAL, v_name);
    SAVEPOINT B;

    SELECT instructorid, SUBSTR(TRIM(lastname || ' ' || NVL(firstname, '')),1,20)
    INTO v_id, v_name
    FROM (
        SELECT i.instructorid, i.lastname, i.firstname, COUNT(c.classid) cnt
        FROM instructor i
        JOIN class c ON i.instructorid = c.instructorid
        GROUP BY i.instructorid, i.lastname, i.firstname
        ORDER BY cnt DESC, i.instructorid
    )
    WHERE ROWNUM = 1;

    v_rollback_id := v_id;

    INSERT INTO Cau1(ID, NAME) VALUES (v_id, v_name);
    SAVEPOINT C;

    SELECT instructorid
    INTO v_id
    FROM instructor
    WHERE TRIM(lastname || ' ' || NVL(firstname, '')) = v_name
      AND ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('Mã giáo viên dạy nhiều lớp nhất: ' || v_id);

    ROLLBACK TO B;

    SELECT SUBSTR(TRIM(lastname || ' ' || NVL(firstname, '')),1,20)
    INTO v_name
    FROM (
        SELECT i.instructorid, i.lastname, i.firstname, COUNT(c.classid) cnt
        FROM instructor i
        JOIN class c ON i.instructorid = c.instructorid
        GROUP BY i.instructorid, i.lastname, i.firstname
        ORDER BY cnt ASC, i.instructorid
    )
    WHERE ROWNUM = 1;

    INSERT INTO Cau1(ID, NAME) VALUES (v_rollback_id, v_name);

    SELECT SUBSTR(TRIM(lastname || ' ' || NVL(firstname, '')),1,20)
    INTO v_name
    FROM (
        SELECT i.instructorid, i.lastname, i.firstname, COUNT(c.classid) cnt
        FROM instructor i
        JOIN class c ON i.instructorid = c.instructorid
        GROUP BY i.instructorid, i.lastname, i.firstname
        ORDER BY cnt DESC, i.instructorid
    )
    WHERE ROWNUM = 1;

    INSERT INTO Cau1(ID, NAME) VALUES (Cau1Seq.NEXTVAL, v_name);

    COMMIT;
END;
/
SHOW ERRORS

CREATE OR REPLACE PROCEDURE find_sname (
    i_student_id IN student.studentid%TYPE,
    o_first_name OUT student.firstname%TYPE,
    o_last_name OUT student.lastname%TYPE
)
AS
BEGIN
    SELECT firstname, lastname
    INTO o_first_name, o_last_name
    FROM student
    WHERE studentid = i_student_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        o_first_name := NULL;
        o_last_name := NULL;
END;
/
SHOW ERRORS

CREATE OR REPLACE PROCEDURE print_student_name (
    i_student_id IN student.studentid%TYPE
)
AS
    o_first_name student.firstname%TYPE;
    o_last_name student.lastname%TYPE;
BEGIN
    find_sname(i_student_id, o_first_name, o_last_name);

    IF o_last_name IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('Không tìm thấy sinh viên có mã: ' || i_student_id);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Tên sinh viên: ' || TRIM(o_last_name || ' ' || NVL(o_first_name, '')));
    END IF;
END;
/
SHOW ERRORS

CREATE OR REPLACE PROCEDURE Discount
AS
BEGIN
    FOR r IN (
        SELECT c.courseno, c.description
        FROM course c
        JOIN class cl ON c.courseno = cl.courseno
        JOIN enrollment e ON cl.classid = e.classid
        GROUP BY c.courseno, c.description
        HAVING COUNT(e.studentid) > 15
    ) LOOP
        UPDATE course
        SET cost = cost * 0.95
        WHERE courseno = r.courseno;

        DBMS_OUTPUT.PUT_LINE('Đã giảm 5% học phí cho môn: ' || r.description);
    END LOOP;

    COMMIT;
END;
/
SHOW ERRORS

CREATE OR REPLACE FUNCTION Total_cost_for_student (
    i_student_id IN student.studentid%TYPE
)
RETURN NUMBER
AS
    v_total NUMBER;
    v_exist NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_exist
    FROM student
    WHERE studentid = i_student_id;

    IF v_exist = 0 THEN
        RETURN NULL;
    END IF;

    SELECT SUM(c.cost)
    INTO v_total
    FROM enrollment e
    JOIN class cl ON e.classid = cl.classid
    JOIN course c ON cl.courseno = c.courseno
    WHERE e.studentid = i_student_id;

    RETURN v_total;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;
/
SHOW ERRORS

CREATE OR REPLACE TRIGGER trg_course_audit
BEFORE INSERT OR UPDATE ON course
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby := USER;
    :NEW.modifieddate := SYSDATE;
END;
/
SHOW ERRORS

CREATE OR REPLACE TRIGGER trg_class_audit
BEFORE INSERT OR UPDATE ON class
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby := USER;
    :NEW.modifieddate := SYSDATE;
END;
/
SHOW ERRORS

CREATE OR REPLACE TRIGGER trg_student_audit
BEFORE INSERT OR UPDATE ON student
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby := USER;
    :NEW.modifieddate := SYSDATE;
END;
/
SHOW ERRORS

CREATE OR REPLACE TRIGGER trg_grade_audit
BEFORE INSERT OR UPDATE ON grade
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby := USER;
    :NEW.modifieddate := SYSDATE;
END;
/
SHOW ERRORS

CREATE OR REPLACE TRIGGER trg_enrollment_audit
BEFORE INSERT OR UPDATE ON enrollment
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby := USER;
    :NEW.modifieddate := SYSDATE;
END;
/
SHOW ERRORS

CREATE OR REPLACE TRIGGER trg_instructor_audit
BEFORE INSERT OR UPDATE ON instructor
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby := USER;
    :NEW.modifieddate := SYSDATE;
END;
/
SHOW ERRORS

CREATE OR REPLACE TRIGGER trg_enrollment_max_3_courses
BEFORE INSERT OR UPDATE ON enrollment
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    IF INSERTING THEN
        SELECT COUNT(*)
        INTO v_count
        FROM enrollment
        WHERE studentid = :NEW.studentid;

        IF v_count >= 3 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Mỗi sinh viên không được đăng ký quá 3 lớp.');
        END IF;
    ELSIF UPDATING THEN
        SELECT COUNT(*)
        INTO v_count
        FROM enrollment
        WHERE studentid = :NEW.studentid
          AND NOT (studentid = :OLD.studentid AND classid = :OLD.classid);

        IF v_count >= 3 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Mỗi sinh viên không được đăng ký quá 3 lớp.');
        END IF;
    END IF;
END;
/
SHOW ERRORS

PROMPT ===== TEST 1: XEM BANG CAU1 =====
SELECT * FROM Cau1 ORDER BY ID;
/

PROMPT ===== TEST 2: PROCEDURE PRINT_STUDENT_NAME =====
BEGIN
    print_student_name(1);
END;
/
SHOW ERRORS

PROMPT ===== TEST 3: FUNCTION TOTAL_COST_FOR_STUDENT =====
DECLARE
    v_total NUMBER;
BEGIN
    v_total := Total_cost_for_student(1);
    DBMS_OUTPUT.PUT_LINE('Tổng học phí sinh viên 1 phải trả: ' || v_total);
END;
/
SHOW ERRORS

PROMPT ===== TEST 4: PROCEDURE DISCOUNT =====
BEGIN
    Discount;
END;
/
SHOW ERRORS

SELECT courseno, description, cost
FROM course
ORDER BY courseno;
/

PROMPT ===== TEST 5: BAI 2 CAU 1 =====
DECLARE
    v_instructor_id NUMBER := 1;
    v_class_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_class_count
    FROM class
    WHERE instructorid = v_instructor_id;

    IF v_class_count >= 5 THEN
        DBMS_OUTPUT.PUT_LINE('Giáo viên này nên nghỉ ngơi!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Số lớp giáo viên này đang dạy: ' || v_class_count);
    END IF;
END;
/
SHOW ERRORS

PROMPT ===== TEST 6: BAI 2 CAU 2 =====
DECLARE
    v_student_id NUMBER := 1;
    v_class_id NUMBER := 101;
    v_grade NUMBER;
BEGIN
    SELECT grade
    INTO v_grade
    FROM grade
    WHERE studentid = v_student_id
      AND classid = v_class_id;

    CASE
        WHEN v_grade BETWEEN 90 AND 100 THEN DBMS_OUTPUT.PUT_LINE('Điểm chữ: A');
        WHEN v_grade BETWEEN 80 AND 89 THEN DBMS_OUTPUT.PUT_LINE('Điểm chữ: B');
        WHEN v_grade BETWEEN 70 AND 79 THEN DBMS_OUTPUT.PUT_LINE('Điểm chữ: C');
        WHEN v_grade BETWEEN 50 AND 69 THEN DBMS_OUTPUT.PUT_LINE('Điểm chữ: D');
        WHEN v_grade BETWEEN 0 AND 49 THEN DBMS_OUTPUT.PUT_LINE('Điểm chữ: F');
        ELSE DBMS_OUTPUT.PUT_LINE('Điểm không hợp lệ');
    END CASE;
END;
/
SHOW ERRORS

PROMPT ===== TEST 7: CURSOR =====
DECLARE
    CURSOR c_course IS
        SELECT courseno, description
        FROM course
        ORDER BY courseno;

    CURSOR c_class(p_courseno NUMBER) IS
        SELECT c.classid, COUNT(e.studentid) student_count
        FROM class c
        LEFT JOIN enrollment e ON c.classid = e.classid
        WHERE c.courseno = p_courseno
        GROUP BY c.classid
        ORDER BY c.classid;
BEGIN
    FOR r_course IN c_course LOOP
        DBMS_OUTPUT.PUT_LINE(r_course.courseno || ' - ' || r_course.description);
        FOR r_class IN c_class(r_course.courseno) LOOP
            DBMS_OUTPUT.PUT_LINE('Lớp ' || r_class.classid || ' có ' || r_class.student_count || ' sinh viên đăng ký');
        END LOOP;
    END LOOP;
END;
/
SHOW ERRORS

PROMPT ===== TEST 8: TRIGGER AUDIT =====
INSERT INTO course (courseno, description, cost, prerequisite, createdby, createddate, modifiedby, modifieddate)
VALUES (60, 'Phân tích hệ thống', 2200000, 20, 'A', SYSDATE, 'A', SYSDATE);
/

SELECT courseno, description, createdby, createddate, modifiedby, modifieddate
FROM course
WHERE courseno = 60;
/

PROMPT ===== TEST 9: TRIGGER GIOI HAN 3 LOP, DONG NAY CO THE BAO LOI CO CHU Y =====
INSERT INTO enrollment
VALUES (1, 401, SYSDATE, 90, SYSDATE, USER, SYSDATE, USER, SYSDATE);
/