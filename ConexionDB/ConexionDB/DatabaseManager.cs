using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace ConexionDB
{
    public class DatabaseManager
    {
        private string connectionString;
        private string logFilePath;

        public DatabaseManager(string connectionString)
        {
            this.connectionString = connectionString;
            this.logFilePath = "log.txt";
        }

        public DataSet ExecuteSelect(string query)
        {
            DataSet dataSet = new DataSet();
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                LogAction($"SELECT: {query}");
                
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        adapter.Fill(dataSet);
                        LogAction($"Resultado: {dataSet.Tables[0].Rows.Count} filas");
                    }
                }
            }
            return dataSet;
        }

        public int ExecuteNonQuery(string query, string operation)
        {
            int filasAfectadas = 0;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                LogAction($"{operation}: {query}");
                
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    filasAfectadas = command.ExecuteNonQuery();
                    LogAction($"Filas afectadas: {filasAfectadas}");
                }
            }
            return filasAfectadas;
        }

        public int Insertar(string tabla, string columnas, string valores)
        {
            string query = $"INSERT INTO {tabla} ({columnas}) VALUES ({valores})";
            return ExecuteNonQuery(query, "INSERT");
        }

        public int Update(string tabla, string valores, string condicion)
        {
            string query = $"UPDATE {tabla} SET {valores} WHERE {condicion}";
            return ExecuteNonQuery(query, "UPDATE");
        }

        public int Delete(string tabla, string condicion)
        {
            string query = $"DELETE FROM {tabla} WHERE {condicion}";
            return ExecuteNonQuery(query, "DELETE");
        }

        private void LogAction(string mensaje)
        {
            try
            {
                string logEntry = $"[{DateTime.Now:HH:mm:ss}] {mensaje}\n";
                File.AppendAllText(logFilePath, logEntry);
            }
            catch
            {
               
            }
        }
    }
}
