class Data
{
  Table dataSet;
  int largest;

  Data() // Initialises Class
  {
    dataSet = ImportData();
    largest = LargestData(dataSet);
    dataSet = ConvertData(dataSet, largest);
  }
  
  Table ImportData()
  {
    dataSet = loadTable("Data.csv", "header"); 
    
     return dataSet;
  }
  
  int LargestData(Table dataSet)
  {
    int largest = 0;
    
    for (TableRow row : dataSet.rows()) 
    {
        int data = row.getInt("Data");
        if (data > largest)
        {
          largest = data;
        }
    }
    
    return largest;
  }
  
  Table ConvertData(Table dataSet, int largest)
  {
    for (int i = 0; i < dataSet.getRowCount(); i++) 
    {
      dataSet.setInt(i, 0, dataSet.getRow(i).getInt(0)*100/largest);
    }
   return dataSet;
  }
  
  int getData(int i)
  {
    return dataSet.getRow(i).getInt(0);
  }
  
  int getDataLength()
  {
    return dataSet.getRowCount();
  }
}
