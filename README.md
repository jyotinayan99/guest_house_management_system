# Guest House Management

A college project preserved in Visual C++. The original Windows Forms application covers reservations, reception, staff, facilities and feedback. A small standalone C++17 program demonstrates the front desk workflow with fictional rooms and rates.

## Start in VS Code on Windows

Install Visual Studio 2022 or its Build Tools with **Desktop development with C++**, MSVC v143 and a Windows SDK. Extract the ZIP and open the folder containing this README. Use **Terminal → Run Task → Run training desk**. Ctrl+Shift+B builds and runs the tests. From PowerShell the equivalent commands are

```powershell
.\scripts\build.cmd test
.\scripts\build.cmd run
```

Try this in a fresh session.

```text
request 101 2 10 12 Sample Guest
approve 1
in 1
charge 1 250
out 1
list
clean 101
quit
```

Expect INR 2,650 for two nights plus extras. The room needs cleaning until the last housekeeping command. Use day numbers 1–366, with departure excluded. Pending requests can compete for a room. Approval reserves it. Use `cancel ID` before check-in. All records disappear on exit.

## Windows Forms demo with local Access data

Install the desktop prerequisites below and the **64-bit** Access database engine with DAO.DBEngine.120 and Microsoft.ACE.OLEDB.12.0. In VS Code run **Run Windows Forms with demo data** or use Windows PowerShell from the repository root.

```powershell
.\scripts\build.cmd demo
```

This builds Debug x64, creates `out\x64\Debug\GuestHouse.demo.accdb` on first use and launches the application with `--demo`. Use **guest**, **admin** or **receptionist** with password **Demo1234**. Try the guest booking history or look for room 101 at reception.

The [generator](scripts/New-DemoDatabase.ps1) contains the schema inferred from the forms and fictional records. Commit the script and source changes to GitHub. The generated databases are ignored. Changes persist locally. To reset the dates and data, close the app, rename the demo file and rerun the command.

Use fictional data only. The historical login uses a .NET Framework hash and the forms build inline SQL. Keep the demo local and never reuse a real password.

## Historical desktop build

Install C++/CLI support for v143 and the .NET Framework 4.8 targeting pack. Run **Build historical Windows Forms** or `.\scripts\build.cmd desktop`. The solution targets Debug Win32. Output goes to `out/Debug`. The desktop uses the original managed C++ framework. The training program is independent and needs no CLR.

The Win32 build requires the 32-bit Microsoft ACE OLE DB 12.0 provider at runtime. Without `--demo`, the application looks for a compatible, sanitised `GuestHouse.accdb` beside the executable. The original database is not distributed. Email recovery is disabled.

## Explore the code

- [Archive plan and verification](docs/Modernisation.md)
- [Original and current form names](docs/SourceMap.md) and [event handlers](docs/Handlers.csv)
- [Domain types](native/domain/Stay.h), [booking rules](native/application/FrontDesk.cpp) and [tests](tests/FrontDeskTests.cpp)

For a portable test run with GCC from the project root

```sh
g++ -std=c++17 -Wall -Wextra -Werror native/application/FrontDesk.cpp tests/FrontDeskTests.cpp -o FrontDeskTests
./FrontDeskTests
```
