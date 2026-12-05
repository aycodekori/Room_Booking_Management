#!/bin/bash
# ============================================================
#  ROOM BOOKING SYSTEM
#  Run: bash room_booking.sh
#
#  Data file format (data/bookings.txt), one booking per line:
#      id|name|room|date|slot|purpose
# ============================================================


# ------------------------------------------------------------
#  SETUP: folder, data file
# ------------------------------------------------------------

# Always run from the folder where this script is saved
cd "$(dirname "$0")" || exit 1

# Create the data folder and file if they do not exist yet
mkdir -p data
DATA_FILE="data/bookings.txt"
touch "$DATA_FILE"


# ------------------------------------------------------------
#  HELPER FUNCTIONS
# ------------------------------------------------------------

# Make a new booking ID: find the biggest ID in the file and add 1
next_id() {
    local last
    last="$(awk -F'|' 'BEGIN{m=0} { if ($1+0 > m) m=$1+0 } END{print m}' "$DATA_FILE")"
    echo $((last + 1))
}

# Wait for Enter so the user can read the output before the menu returns
pause() {
    echo
    read -r -p "Press Enter to continue..." _
}

# Print the main menu
show_menu() {
    echo
    echo "=========================================="
    echo "         ROOM BOOKING SYSTEM"
    echo "=========================================="
    echo "  1) Book a room"
    echo "  2) View all bookings"
    echo "  3) Check room availability"
    echo "  4) Cancel a booking"
    echo "  5) Exit"
    echo "=========================================="
}

# Check that a date looks like YYYY-MM-DD (format check only)
valid_date() {
    [[ "$1" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]
}


# ------------------------------------------------------------
#  OPTION 1: BOOK A ROOM
# ------------------------------------------------------------
book_room() {
    echo
    echo "----------- BOOK A ROOM -----------"

    # Step 1: take input from the user
    read -r -p "Your name: " name
    read -r -p "Room number: " room
    read -r -p "Date (YYYY-MM-DD): " date
    read -r -p "Time slot (e.g. 10:00-11:00): " slot
    read -r -p "Purpose: " purpose

    # Step 2: make sure nothing is empty and the date format is correct
    if [[ -z "$name" || -z "$room" || -z "$purpose" ]] || ! valid_date "$date" || [[ -z "$slot" ]]; then
        echo "Invalid input. Please check the details and try again."
        return
    fi

    # Step 3: prevent two bookings for the same room, date, and time slot
    if awk -F'|' -v r="$room" -v d="$date" -v s="$slot" \
        '$3==r && $4==d && $5==s { found=1 } END { exit !found }' "$DATA_FILE"; then
        echo "Sorry, this room is already booked for that date and time."
        return
    fi

    # Step 4: create the booking ID
    local id
    id="$(next_id)"

    # Step 5: replace '|' in the text so it cannot break the data file
    name="${name//|/-}"
    room="${room//|/-}"
    purpose="${purpose//|/-}"

    # Step 6: save the booking as a new line in the data file
    printf '%s|%s|%s|%s|%s|%s\n' "$id" "$name" "$room" "$date" "$slot" "$purpose" >> "$DATA_FILE"

    echo
    echo "Room booked successfully!"
    echo "Your Booking ID: $id"
}


# ------------------------------------------------------------
#  OPTION 2: VIEW ALL BOOKINGS
# ------------------------------------------------------------
view_bookings() {
    echo
    echo "---------------- ALL BOOKINGS ----------------"

    # If the data file is empty, there is nothing to show
    if [[ ! -s "$DATA_FILE" ]]; then
        echo "No bookings found."
        return
    fi

    # Print the table header
    printf '%-6s %-20s %-12s %-12s %-16s %s\n' "ID" "NAME" "ROOM" "DATE" "TIME" "PURPOSE"
    echo "----------------------------------------------------------------------------"

    # Read the file line by line and print each booking as a table row
    while IFS='|' read -r id name room date slot purpose; do
        printf '%-6s %-20.20s %-12.12s %-12s %-16s %s\n' "$id" "$name" "$room" "$date" "$slot" "$purpose"
    done < "$DATA_FILE"
}


# ------------------------------------------------------------
#  OPTION 3: CHECK ROOM AVAILABILITY
# ------------------------------------------------------------
check_availability() {
    echo
    echo "------- CHECK ROOM AVAILABILITY -------"

    # Step 1: take input from the user
    read -r -p "Room number: " room
    read -r -p "Date (YYYY-MM-DD): " date
    read -r -p "Time slot (e.g. 10:00-11:00): " slot

    # Step 2: validate the input
    if [[ -z "$room" ]] || ! valid_date "$date" || [[ -z "$slot" ]]; then
        echo "Invalid input. Please check the details and try again."
        return
    fi

    # Step 3: look for a matching booking (same room, date and slot)
    if awk -F'|' -v r="$room" -v d="$date" -v s="$slot" \
        '$3==r && $4==d && $5==s { found=1 } END { exit !found }' "$DATA_FILE"; then
        echo "Room $room : BOOKED"
    else
        echo "Room $room : AVAILABLE"
    fi
}


# ------------------------------------------------------------
#  OPTION 4: CANCEL A BOOKING
# ------------------------------------------------------------
cancel_booking() {
    echo
    echo "----------- CANCEL BOOKING -----------"
    read -r -p "Enter Booking ID: " cancel_id

    # Step 1: the ID must be a number
    if [[ ! "$cancel_id" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid numeric Booking ID."
        return
    fi

    # Step 2: check that a booking with this ID exists
    if ! awk -F'|' -v id="$cancel_id" '$1==id { found=1 } END { exit !found }' "$DATA_FILE"; then
        echo "Booking ID $cancel_id was not found."
        return
    fi

    # Step 3: copy every line except the cancelled one into a temp file,
    #         then put the result back into the data file
    local temp_file
    temp_file="$(mktemp)"
    awk -F'|' -v id="$cancel_id" '$1!=id' "$DATA_FILE" > "$temp_file"
    cat "$temp_file" > "$DATA_FILE"
    rm -f "$temp_file"

    echo "Booking ID $cancel_id has been cancelled."
}


# ------------------------------------------------------------
#  MAIN LOOP: show the menu and run the chosen option
# ------------------------------------------------------------
while true; do
    show_menu
    read -r -p "Choose an option (1-5): " choice

    case "$choice" in
        1) book_room; pause ;;
        2) view_bookings; pause ;;
        3) check_availability; pause ;;
        4) cancel_booking; pause ;;
        5) echo "Thank you for using Room Booking System!"; exit 0 ;;
        *) echo "Invalid option."; pause ;;
    esac
done
