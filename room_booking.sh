#!/bin/bash
# ROOM BOOKING - Book / Cancel / View
# Run: bash room_booking.sh

cd "$(dirname "$0")"          # always run from the project folder

# date -> seconds (works on Linux, Windows Git Bash and macOS)
to_seconds() {
    TZ=UTC date -d "$1" +%s 2>/dev/null || TZ=UTC date -j -f "%Y-%m-%d %H:%M:%S" "$1 00:00:00" +%s 2>/dev/null
}

ROOMS="data/rooms.txt"        # room|type|price
BOOKINGS="data/bookings.txt"  # id|room|guest|phone|checkin|checkout|nights|total|status
touch $BOOKINGS

# ---------- 1. BOOK ----------
book_room() {
    echo "Available rooms:"
    while IFS='|' read -r room type price; do
        echo "  $room ($type) - $price BDT/night"
    done < $ROOMS

    read -p "Room number: " room
    read -p "Check-in  (YYYY-MM-DD): " cin
    read -p "Check-out (YYYY-MM-DD): " cout

    # find room price
    price=""
    while IFS='|' read -r r t p; do
        if [ "$r" = "$room" ]; then price=$p; fi
    done < $ROOMS
    if [ -z "$price" ]; then echo "Room not found"; return; fi

    # dates must be valid
    s_in=$(to_seconds "$cin"); s_out=$(to_seconds "$cout")
    if [ -z "$s_in" ] || [ -z "$s_out" ]; then echo "Invalid date (use YYYY-MM-DD)"; return; fi

    # check-out must be after check-in
    if [[ ! "$cout" > "$cin" ]]; then echo "Check-out must be after check-in"; return; fi

    # is the room already booked on these dates?
    while IFS='|' read -r id r g p ci co n t status; do
        if [ "$r" = "$room" ] && [ "$status" = "Active" ] && [[ "$cin" < "$co" ]] && [[ "$cout" > "$ci" ]]; then
            echo "Room already booked ($ci to $co)"
            return
        fi
    done < $BOOKINGS

    read -p "Guest name: " guest
    read -p "Phone: " phone

    # calculate nights and total
    nights=$(( (s_out - s_in) / 86400 ))
    total=$(( nights * price ))

    # new booking id
    count=$(wc -l < $BOOKINGS)
    id=$(printf "BK%03d" $((count + 1)))

    echo "$id|$room|$guest|$phone|$cin|$cout|$nights|$total|Active" >> $BOOKINGS
    echo "Booked! ID: $id | $nights night(s) | Total: $total BDT"
}

# ---------- 2. CANCEL ----------
cancel_booking() {
    read -p "Booking ID: " cancel_id
    found=no
    > data/temp.txt
    while IFS='|' read -r id room guest phone cin cout nights total status; do
        if [ "$id" = "$cancel_id" ] && [ "$status" = "Active" ]; then
            status="Cancelled"
            found=yes
        fi
        echo "$id|$room|$guest|$phone|$cin|$cout|$nights|$total|$status" >> data/temp.txt
    done < $BOOKINGS
    mv data/temp.txt $BOOKINGS

    if [ $found = yes ]; then echo "Booking $cancel_id cancelled."; else echo "Active booking not found"; fi
}

# ---------- 3. VIEW ----------
view_bookings() {
    echo "--- Booked ---"
    while IFS='|' read -r id room guest phone cin cout nights total status; do
        if [ "$status" = "Active" ]; then
            echo "$id | Room $room | $guest ($phone) | $cin to $cout | $total BDT"
        fi
    done < $BOOKINGS

    echo "--- Cancelled ---"
    while IFS='|' read -r id room guest phone cin cout nights total status; do
        if [ "$status" = "Cancelled" ]; then
            echo "$id | Room $room | $guest ($phone) | $cin to $cout | $total BDT"
        fi
    done < $BOOKINGS
}

# ---------- MENU ----------
while true; do
    echo
    echo "1) Book room   2) Cancel booking   3) View bookings   0) Exit"
    read -p "Choose: " choice
    echo
    if   [ "$choice" = 1 ]; then book_room
    elif [ "$choice" = 2 ]; then cancel_booking
    elif [ "$choice" = 3 ]; then view_bookings
    elif [ "$choice" = 0 ]; then exit
    else echo "Invalid choice"
    fi
done
