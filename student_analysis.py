import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="abc@123",
    database="student_analysis"
)

query = "SELECT * FROM studentsdetail"
df = pd.read_sql(query, conn)

print(df)

subject_avg = df.groupby('subject')['marks'].mean()
print("\nSubject-wise Average Marks:")
print(subject_avg)

student_total = df.groupby('name')['marks'].sum()
print("\nTotal Marks of Each Student:")
print(student_total)

df['result'] = df['marks'].apply(lambda x: 'Pass' if x >= 50 else 'Fail')

df.to_csv("student_performance_report.csv", index=False)
print("\nCSV file exported successfully!")

subject_avg.plot(kind='bar')
plt.title("Average Marks by Subject")
plt.xlabel("Subject")
plt.ylabel("Average Marks")
plt.tight_layout()
plt.show()

conn.close()
