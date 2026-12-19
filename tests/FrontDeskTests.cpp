#include "../native/application/FrontDesk.h"
#include <iostream>
using namespace guesthouse;

void check(bool ok) {
    if (!ok) throw std::runtime_error("Check failed");
}
template<class F> void rejects(F action) {
    try { action(); } catch (const std::logic_error&) { return; }
    throw std::runtime_error("Expected rejection");
}
int main() {
    FrontDesk desk({{101, 2, 1200}, {102, 1, 850}});
    rejects([]{ FrontDesk duplicate({{1,1,100},{1,1,200}}); });
    rejects([&]{ desk.request(101," ",1,{1,2}); });
    rejects([&]{ desk.request(101,"Guest",3,{1,2}); });
    rejects([&]{ desk.request(101,"Guest",1,{2,2}); });
    rejects([&]{ desk.request(999,"Guest",1,{1,2}); });
    int first = desk.request(101,"A",2,{10,12});
    check(desk.bookings().front().guestCount == 2);
    int conflict = desk.request(101,"B",1,{11,14});
    int next = desk.request(101,"C",1,{12,13});
    rejects([&]{ desk.checkIn(first); });
    desk.approve(first);
    rejects([&]{ desk.approve(conflict); });
    desk.cancel(conflict);
    rejects([&]{ desk.approve(conflict); });
    desk.approve(next);
    desk.checkIn(first);
    rejects([&]{ desk.checkIn(next); });
    rejects([&]{ desk.addCharge(first,-100); });
    desk.addCharge(first,250);
    check(desk.checkOut(first)==2650);
    rejects([&]{ desk.checkOut(first); });
    check(desk.needsCleaning(101));
    rejects([&]{ desk.checkIn(next); });
    desk.markClean(101);
    desk.checkIn(next);
    check(desk.checkOut(next)==1200);
    std::cout << "Front desk checks passed\n";
}
