public class GeneralStudentClass {
    public void createStudent(){
        // accessing the  student class

        Student s1 = new Student();
         s1.Name = 'Marufa';
         s1.SchoolName='BAF SHAHEEN';
         s1.BirthDate =date.newInstance(1990, 06, 27);

        system.debug(s1);

      Student s2 = new Student();
      s2.Name = 'Sumi';
      s2.SchoolName='BAF SHAHEEN';
      s2.BirthDate =date.newInstance(1989, 06, 27);

     system.debug(s2);


    }
   
}