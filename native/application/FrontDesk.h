#pragma once
#include "../domain/Stay.h"
#include <vector>

namespace guesthouse {
class FrontDesk {
public:
    explicit FrontDesk(std::vector<Room> rooms);
    int request(int room, std::string guest, int guests, Stay stay);
    void approve(int id);
    void cancel(int id);
    void checkIn(int id);
    void addCharge(int id, int rupees);
    std::int64_t checkOut(int id);
    void markClean(int room);
    bool needsCleaning(int room) const;
    const std::vector<Booking>& bookings() const { return bookings_; }
    const std::vector<Room>& rooms() const { return rooms_; }
private:
    std::vector<Room> rooms_;
    std::vector<Booking> bookings_;
    std::vector<int> dirtyRooms_;
    Booking& booking(int id);
    const Room& findRoom(int number) const;
};
}
