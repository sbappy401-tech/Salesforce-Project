@istest
public class cl_BmiclassTest {
     @IsTest
    public static void calculateBMITest1()
    {
        Decimal weight = 60;
        Decimal height = 1.2;
        Decimal result = cl_Bmiclass.calculateBMI(weight,height);
        result = result.setScale(2);
        system.assertEquals(41.67,result,'bmi should be 41.67 for 60 kg and 1.2  mtr height');
    }
    @isTest
    public static void CalculatBMITest2()
    {
        Decimal weight= 0;
        decimal height = 1.2;
        Decimal result =cl_Bmiclass.calculateBMI(weight, height);
        result= result.setScale(2);
        system.assertEquals(0, result, 'BMI should be 0 for 0kg weight and 1.2 mtr height');
            
    }
     @isTest
    public static void calculateBMITest3(){
		Decimal weight = 60;
        Decimal height = 0;

        Decimal result = cl_Bmiclass.calculateBMI(weight, height);
        System.assertEquals(-1, result, 'Invalid input');
    }
    @isTest
    public static void calculateBMITest4(){
		Decimal weight = -60;
        Decimal height = 1.2;

        Decimal result = cl_Bmiclass.calculateBMI(weight, height);
        System.assertEquals(-1, result, 'Invalid input');
}
      @isTest
    public static void calculateBMITest5(){
		Decimal weight = 60;
        Decimal height = -1.2;

        Decimal result = cl_Bmiclass.calculateBMI(weight, height);
        System.assertEquals(-1, result, 'Invalid input');
    }
    @isTest
    public static void calculatePaceTest1(){
        Decimal distance = 10;
        Decimal minutes = 60;

        Decimal result = cl_Bmiclass.calculatePace(distance, minutes);
        System.assertEquals(10, result, 'Pace should 10km/hr for 10 km in 60 minutes');
    }
    @isTest
    public static void calculatePaceTest2(){
        Decimal distance = 10;
        Decimal minutes = 0;

        Decimal result = cl_Bmiclass.calculatePace(distance, minutes);
        System.assertEquals(-1, result, 'Invalid input');
    }

    @isTest
    public static void calculatePaceTest3(){
        Decimal distance = 0;
        Decimal minutes = 60;

        Decimal result = cl_Bmiclass.calculatePace(distance, minutes);
        System.assertEquals(0, result, 'Pace should 0km/hr for 0 km in 60 minutes');
    }

    @isTest
    public static void calculatePaceTest4(){
        Decimal distance = -10;
        Decimal minutes = 60;

        Decimal result = cl_Bmiclass.calculatePace(distance, minutes);
        System.assertEquals(-1, result, 'Invalid input');
    }

    @isTest
    public static void calculatePaceTest5(){
        Decimal distance = 10;
        Decimal minutes = -60;

        Decimal result = cl_Bmiclass.calculatePace(distance, minutes);
        System.assertEquals(-1, result, 'Invalid input');
    }
}