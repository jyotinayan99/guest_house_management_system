#pragma once
#include <string>
#include <stdexcept>
#include <cstdint>

namespace guesthouse {
struct Room {
    int number;
    int beds;
    int nightlyRupees;
};

struct Stay {
    int arrival;
    int departure;

    int nights() const { return departure - arrival; }
    bool overlaps(Stay other) const {
        return arrival < other.departure && other.arrival < departure;
    }
    void validate() const {
        if (arrival < 1 || departure > 366 || departure <= arrival)
            throw std::invalid_argument("Use day numbers 1 to 366 and depart after arrival.");
    }
};

enum class State { Pending, Approved, CheckedIn, CheckedOut, Cancelled };

inline const char* label(State state) {
    switch (state) {
    case State::Pending: return "Pending";
    case State::Approved: return "Approved";
    case State::CheckedIn: return "Checked in";
    case State::CheckedOut: return "Checked out";
    case State::Cancelled: return "Cancelled";
    }
    throw std::logic_error("Unknown state");
}

struct Booking {
    int id;
    Room room;
    std::string guest;
    int guestCount;
    Stay stay;
    State state = State::Pending;
    std::int64_t extras = 0;

    std::int64_t bill() const {
        return static_cast<std::int64_t>(room.nightlyRupees) * stay.nights() + extras;
    }
};
}
