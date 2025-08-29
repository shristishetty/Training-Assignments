import java.util.Arrays;
public class Association {
    public static void main(String[] args){

        Studio studio = new Studio();

        Actor[] actor={
                new Actor("A"),
                new Actor("B"),
                new Actor("C")
        };
        Story story =new Story("ABC","Horror");
        Camera camera = new Camera("Sony");

        Movie movie =studio.makeMovie(actor, story,camera);
        movie.showDetails();
        movie.showDetails(actor);
    }
}
//
class Companys{

    public Companys() {
        System.out.println("Company invoked");
    }
}
class Studio extends Companys{
    Team team = new Team();


    public Studio() {
        this.team = team;
        System.out.println("Studio invoked");
    }

    Movie makeMovie(Actor[] actors, Story story, Camera camera){
        System.out.println("Title: "+story.title + " Genre: " + story.genre);
        System.out.println("Actors: "+ Arrays.toString(actors));
        System.out.println("Camera: "+ camera.brand);

        team.shoot(story);
        team.shoot(story,Arrays.copyOfRange(actors,0,2));

        float budget = 5000 + actors.length *2000;
        return new Movie(story.title,budget);
    }
}
class Team{
    public Team() {
        System.out.println("Team invoked");
    }

    void shoot(Story story){

        System.out.println("Shooting "+ story.title);
    }
    void shoot(Story story, Actor[] actor){
        System.out.println("Shooting specific scene---");
        System.out.println("Actors in scene: "+ Arrays.toString(actor));
        System.out.println("Shooting "+ story.title);
    }

}

class Actor{
    String name;
    Actor(String name){
        this.name = name;
    }

    public String toString(){
        return name;
    }
}

class Story{
    String title;
    String genre;


    Story(String title, String genre){
        System.out.println("Story invoked");
        this.title=title;
        this.genre=genre;
    }
}

class Camera{
    String brand;
    Camera (String brand){
        System.out.println("Camera invoked");
        this.brand = brand;
    }
}

class Movie{
    String title;
    float budget;

    Movie(String title, float budget){
        System.out.println("Movieeee");
        this.title=title;
        this.budget=budget;
    }

    void showDetails(){
        System.out.println("\nMovie Details -----");
        System.out.println("Title: "+ title);
        System.out.println("Budget: "+ budget);
    }

    void showDetails(Actor[] actors){
        System.out.println("\nMovie Details with actors -----");
        System.out.println("Title: "+ title);
        System.out.println("Actors: "+ Arrays.toString(actors));
        System.out.println("Budget: "+ budget);
    }
}
