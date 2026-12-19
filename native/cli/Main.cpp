#include "../application/FrontDesk.h"
#include <iostream>
#include <sstream>

using namespace guesthouse;

int main() {
    FrontDesk desk({{101, 2, 1200}, {102, 1, 850}, {201, 4, 2100}});
    std::cout << "Guest House | training desk | in-memory session\n"
                 "request ROOM GUESTS ARRIVAL_DAY DEPARTURE_DAY NAME\n"
                 "approve ID | cancel ID | in ID | charge ID INR | out ID\n"
                 "clean ROOM | list | quit\n";
    std::string line;
    while (std::cout << "> " && std::getline(std::cin, line)) {
        std::istringstream input(line);
        std::string command, guest;
        int id, count, start, end;
        input >> command;
        try {
            if (command == "quit") break;
            if (command == "list") {
                for (const auto& room : desk.rooms())
                    std::cout << room.number << " | " << room.beds << " beds | INR "
                              << room.nightlyRupees << (desk.needsCleaning(room.number) ? " | clean required" : "") << '\n';
                for (const auto& b : desk.bookings())
                    std::cout << "#" << b.id << " | " << b.room.number << " | " << b.guest << " | guests " << b.guestCount
                              << " | " << b.stay.arrival << "-" << b.stay.departure << " | " << label(b.state) << '\n';
                continue;
            }
            if (!(input >> id)) throw std::invalid_argument("Enter a command and numeric ID");
            if (command == "request" && input >> count >> start >> end) {
                std::getline(input >> std::ws, guest);
                auto number = desk.request(id, guest, count, {start, end});
                std::cout << "Booking #" << number << '\n';
            } else if (command == "approve") desk.approve(id);
            else if (command == "cancel") desk.cancel(id);
            else if (command == "in") desk.checkIn(id);
            else if (command == "charge" && input >> count) desk.addCharge(id, count);
            else if (command == "out") {
                auto total = desk.checkOut(id);
                std::cout << "Invoice INR " << total << '\n';
            } else if (command == "clean") desk.markClean(id);
            else throw std::invalid_argument("Unknown command or incomplete arguments");
        } catch (const std::exception& error) {
            std::cout << "Rejected: " << error.what() << '\n';
        }
    }
}
