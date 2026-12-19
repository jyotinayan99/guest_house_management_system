#pragma once
namespace GuestHouseManagement {
    public ref class DatabaseSettings abstract sealed {
    public:
        static System::String^ FilePath() {
            bool demo = System::Array::IndexOf<System::String^>(
                System::Environment::GetCommandLineArgs(), "--demo") >= 0;
            System::String^ file = demo ? "GuestHouse.demo.accdb" : "GuestHouse.accdb";
            return System::IO::Path::Combine(System::Windows::Forms::Application::StartupPath, file);
        }
        static System::String^ ConnectionString() {
            auto builder = gcnew System::Data::OleDb::OleDbConnectionStringBuilder();
            builder->Provider = "Microsoft.ACE.OLEDB.12.0";
            builder->DataSource = FilePath();
            return builder->ConnectionString;
        }
    };
}
