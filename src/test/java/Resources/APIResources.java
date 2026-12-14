package Resources;


//enum is a special class in Java which collection of constants or methods. 

public enum APIResources {

	AddPlaceAPI ("/maps/api/place/add/json"),
	GetPlaceAPI ("/maps/api/place/get/json"),
	DeletePlaceAPI ("/maps/api/place/delete/json");
	private String resource; 
	
	APIResources(String resource)
	{
		this.resource = resource;     //this refers to current class variable 
	}
	
	public String getResource() 
	{
		return resource;
	}
}
