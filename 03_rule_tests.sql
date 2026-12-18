USE hotel_easy;
INSERT INTO reservations (guest_id,room_id,check_in,check_out,num_guests,nightly_rate) VALUES (2,1,'2027-01-07','2027-01-05',1,70);
INSERT INTO guests (first_name,last_name,email) VALUES ('A','B','anna.becker@example.com');
DELETE FROM guests WHERE guest_id = 1;
INSERT INTO reservations (guest_id,room_id,check_in,check_out,num_guests,nightly_rate,status) VALUES (2,1,'2027-01-05','2027-01-07',1,70,'maybe');
