import psycopg2
from tabulate import tabulate

def run_queries():
    try:
        conn = psycopg2.connect(
            host="localhost",
            database="university_db",
            user="user",
            password="password"
        )
        cur = conn.cursor()

        def print_table(title, query, params=None):
            print(f"\n=== {title} ===")
            cur.execute(query, params or ())
            rows = cur.fetchall()
            headers = [desc[0] for desc in cur.description]
            print(tabulate(rows, headers=headers, tablefmt="grid"))
        print_table("Таблиця: Студенти", "SELECT * FROM students")
        print_table("Таблиця: Предмети", "SELECT * FROM subjects")
        print_table("Старости", "SELECT last_name, first_name, faculty FROM students WHERE is_leader = True ORDER BY last_name")
        print_table("Середній бал", "SELECT s.last_name, ROUND(AVG(e.grade), 2) as avg_grade FROM students s JOIN exam_results e ON s.student_id = e.student_id GROUP BY s.last_name")
        print_table("Загальна кількість годин", "SELECT name, (hours_per_semester * semesters_count) as total_hours FROM subjects")
        subject_name = 'Програмування Python'
        print_table(f"Успішність: {subject_name}", 
                    "SELECT s.last_name, e.grade FROM students s JOIN exam_results e ON s.student_id = e.student_id JOIN subjects sub ON e.subject_id = sub.subject_id WHERE sub.name = %s", (subject_name,))
        print_table("Студентів за факультетами", "SELECT faculty, COUNT(*) FROM students GROUP BY faculty")
        print_table("Оцінки по предметах (Перехресний запит)", """
            SELECT s.last_name, 
            MAX(CASE WHEN sub.name = 'Програмування Python' THEN e.grade END) AS "Python",
            MAX(CASE WHEN sub.name = 'Вища математика' THEN e.grade END) AS "Math",
            MAX(CASE WHEN sub.name = 'Бази даних' THEN e.grade END) AS "DB"
            FROM students s
            LEFT JOIN exam_results e ON s.student_id = e.student_id
            LEFT JOIN subjects sub ON e.subject_id = sub.subject_id
            GROUP BY s.last_name
        """)
        cur.close()
        conn.close()
    except Exception as e:
        print(f"Помилка: {e}")

if __name__ == "__main__":
    run_queries()