#include "Common.h"
#include "WelcomeForm.h"
int selectedStaffId = 0;
using namespace GuestHouseManagement;
using namespace System::Windows::Forms;
[System::STAThreadAttribute]
int main(cli::array<System::String^>^ args) {
    Application::EnableVisualStyles();
    Application::SetCompatibleTextRenderingDefault(false);
    if (!System::IO::File::Exists(DatabaseSettings::FilePath())) {
        MessageBox::Show("Missing database: " + DatabaseSettings::FilePath() +
            "\nRun scripts\\build.cmd demo for sample data.", "Guest House");
        return 2;
    }
    Application::Run(gcnew WelcomeForm());
    return 0;
}
