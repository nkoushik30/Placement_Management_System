public class Getcolors {
    public static void color(){
    	List<String> colors = new List<String>();
        colors.add('green');
        colors.add('blue');
        colors.add('black');
        for(String s : colors){
			System.debug(s);
        }
    }
}