#include "FrontDesk.h"
#include <algorithm>
#include <utility>

namespace guesthouse {
FrontDesk::FrontDesk(std::vector<Room> rooms) {
    for (auto room : rooms) {
        if (room.number < 1 || room.beds < 1 || room.nightlyRupees < 1)
            throw std::invalid_argument("Invalid room");
        for (auto existing : rooms_)
            if (existing.number == room.number) throw std::invalid_argument("Duplicate room");
        rooms_.push_back(room);
    }
}

const Room& FrontDesk::findRoom(int number) const {
    for (const auto& room : rooms_)
        if (room.number == number) return room;
    throw std::invalid_argument("Unknown room");
}

Booking& FrontDesk::booking(int id) {
    for (auto& entry : bookings_)
        if (entry.id == id) return entry;
    throw std::invalid_argument("Unknown booking");
}

int FrontDesk::request(int number, std::string guest, int guests, Stay stay) {
    stay.validate();
    const auto& room = findRoom(number);
    if (guests < 1 || guests > room.beds) throw std::invalid_argument("Invalid occupancy");
    if (guest.find_first_not_of(" \t\r\n") == std::string::npos)
        throw std::invalid_argument("Guest name required");
    const int id = static_cast<int>(bookings_.size()) + 1;
    bookings_.push_back({id, room, std::move(guest), guests, stay});
    return id;
}

void FrontDesk::approve(int id) {
    auto& next = booking(id);
    if (next.state != State::Pending) throw std::logic_error("Expected pending booking");
    for (const auto& other : bookings_) {
        if (other.room.number == next.room.number && other.state != State::Cancelled &&
            other.state != State::Pending && next.stay.overlaps(other.stay))
            throw std::logic_error("Dates conflict with a confirmed stay");
    }
    next.state = State::Approved;
}

void FrontDesk::cancel(int id) {
    auto& entry = booking(id);
    if (entry.state != State::Pending && entry.state != State::Approved)
        throw std::logic_error("Only pending or approved requests can be cancelled");
    entry.state = State::Cancelled;
}

void FrontDesk::checkIn(int id) {
    auto& entry = booking(id);
    if (entry.state != State::Approved) throw std::logic_error("Approval required");
    if (needsCleaning(entry.room.number)) throw std::logic_error("Housekeeping required");
    for (const auto& other : bookings_)
        if (other.room.number == entry.room.number && other.state == State::CheckedIn)
            throw std::logic_error("Room occupied");
    entry.state = State::CheckedIn;
}

void FrontDesk::addCharge(int id, int rupees) {
    auto& entry = booking(id);
    if (entry.state != State::CheckedIn || rupees <= 0 || entry.extras > 1000000000LL - rupees)
        throw std::invalid_argument("Check the stay and charge amount");
    entry.extras += rupees;
}

std::int64_t FrontDesk::checkOut(int id) {
    auto& entry = booking(id);
    if (entry.state != State::CheckedIn) throw std::logic_error("Check-in required");
    dirtyRooms_.push_back(entry.room.number);
    entry.state = State::CheckedOut;
    return entry.bill();
}

bool FrontDesk::needsCleaning(int room) const {
    findRoom(room);
    return std::find(dirtyRooms_.begin(), dirtyRooms_.end(), room) != dirtyRooms_.end();
}

void FrontDesk::markClean(int room) {
    if (!needsCleaning(room)) throw std::logic_error("Room already clean");
    dirtyRooms_.erase(std::find(dirtyRooms_.begin(), dirtyRooms_.end(), room));
}
}
