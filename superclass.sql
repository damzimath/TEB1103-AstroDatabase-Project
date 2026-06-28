-- Create a table named STUDENT
CREATE TABLE STUDENT (
    STUDENT_ID     NUMBER(5) PRIMARY KEY,
    FIRST_NAME     VARCHAR2(50) NOT NULL,
    LAST_NAME      VARCHAR2(50) NOT NULL,
    GENDER         CHAR(1),
    DATE_OF_BIRTH  DATE,
    EMAIL          VARCHAR2(100) UNIQUE,
    PHONE_NUMBER   VARCHAR2(15),
    ADDRESS        VARCHAR2(150),
    COURSE         VARCHAR2(50),
    ENROLL_DATE    DATE DEFAULT SYSDATE
);

-- Insert one record
INSERT INTO STUDENT (
    STUDENT_ID,
    FIRST_NAME,
    LAST_NAME,
    GENDER,
    DATE_OF_BIRTH,
    EMAIL,
    PHONE_NUMBER,
    ADDRESS,
    COURSE,
    ENROLL_DATE
)
VALUES (
    1001,
    'John',
    'Doe',
    'M',
    TO_DATE('15-05-2003','DD-MM-YYYY'),
    'john.doe@email.com',
    '0123456789',
    '123 Main Street',
    'Computer Science',
    SYSDATE
);

-- Save changes
COMMIT;

-- Display the data
SELECT * FROM STUDENT;

