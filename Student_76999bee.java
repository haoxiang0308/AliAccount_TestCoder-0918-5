public class Student {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private double grade;
    
    // 构造函数
    public Student(String name, int age, String studentId, double grade) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.grade = grade;
    }
    
    // 获取姓名
    public String getName() {
        return name;
    }
    
    // 设置姓名
    public void setName(String name) {
        this.name = name;
    }
    
    // 获取年龄
    public int getAge() {
        return age;
    }
    
    // 设置年龄
    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }
    
    // 获取学号
    public String getStudentId() {
        return studentId;
    }
    
    // 设置学号
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    // 获取成绩
    public double getGrade() {
        return grade;
    }
    
    // 设置成绩
    public void setGrade(double grade) {
        if (grade >= 0 && grade <= 100) {
            this.grade = grade;
        }
    }
    
    // 显示学生信息
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("成绩: " + grade);
    }
    
    // 判断学生是否及格
    public boolean isPass() {
        return grade >= 60;
    }
    
    // 获取成绩等级
    public String getGradeLevel() {
        if (grade >= 90) {
            return "A";
        } else if (grade >= 80) {
            return "B";
        } else if (grade >= 70) {
            return "C";
        } else if (grade >= 60) {
            return "D";
        } else {
            return "F";
        }
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", grade=" + grade +
                ", gradeLevel='" + getGradeLevel() + '\'' +
                '}';
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "S001", 85.5);
        Student student2 = new Student("李四", 19, "S002", 92.0);
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println("是否及格: " + student1.isPass());
        System.out.println("成绩等级: " + student1.getGradeLevel());
        System.out.println();
        
        student2.displayInfo();
        System.out.println("是否及格: " + student2.isPass());
        System.out.println("成绩等级: " + student2.getGradeLevel());
        System.out.println();
        
        // 测试toString方法
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}