class Data
{
  int[] data;
  

  Data() // Initialises Class
  {
    
  }
  
  Table table;

  //length is table.getRowCount()
   
  void ImportData() // Set colour attribute
  {
    table = loadTable("Data.csv");
    
    

    //for (TableRow row : table.rows()) 
    //{

     println(table.rows());
      //String species = row.getString("species");
      //String name = row.getString("name");


    }
  }

  
}
