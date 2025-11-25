import streamlit as st
from datetime import datetime, timedelta
import pandas as pd

# Initialize data
classes = [f"Class {i}" for i in range(1, 11)]
periods = [f"Period {i}" for i in range(1, 9)]
teachers = {}

# Define school timings
start_time = datetime.strptime("09:00", "%H:%M")
period_duration = timedelta(minutes=40)
break_duration = timedelta(minutes=30)

# Generate the schedule
def generate_schedule():
    schedule = {class_name: {period: None for period in periods} for class_name in classes}

    for period in periods:
        assigned_teachers = set()
        for class_name in classes:
            for teacher, available_classes in teachers.items():
                if class_name in available_classes and teacher not in assigned_teachers:
                    schedule[class_name][period] = teacher
                    assigned_teachers.add(teacher)
                    break

    return schedule

# Calculate minimum teachers required
def calculate_min_teachers():
    teachers_1_to_5 = set()
    teachers_6_to_10 = set()

    for teacher, available_classes in teachers.items():
        for cls in available_classes:
            if "Class 1" <= cls <= "Class 5":
                teachers_1_to_5.add(teacher)
            if "Class 6" <= cls <= "Class 10":
                teachers_6_to_10.add(teacher)

    return len(teachers_1_to_5), len(teachers_6_to_10)

# Streamlit UI
st.title("School Timetable Generator")
st.subheader("Enter Teacher Details")

# Input teacher details
with st.form("add_teacher_form"):
    name = st.text_input("Teacher Name")
    availability = st.text_input("Classes (e.g., 1-5)")
    add_teacher = st.form_submit_button("Add Teacher")

if add_teacher:
    if name and availability:
        available_classes = [f"Class {i}" for i in range(int(availability.split('-')[0]), int(availability.split('-')[1]) + 1)]
        teachers[name] = available_classes
        st.success(f"Teacher {name} added successfully!")
    else:
        st.error("Please provide both name and availability.")

# Show added teachers
if teachers:
    st.subheader("Teachers")
    for teacher, available_classes in teachers.items():
        st.write(f"{teacher}: {', '.join(available_classes)}")

# Generate and display schedule
if st.button("Generate Schedule"):
    schedule = generate_schedule()
    min_teachers_1_to_5, min_teachers_6_to_10 = calculate_min_teachers()

    st.subheader("Minimum Teachers Required")
    st.write(f"Classes 1-5: {min_teachers_1_to_5}")
    st.write(f"Classes 6-10: {min_teachers_6_to_10}")

    # Create timetable dataframe
    current_time = start_time
    time_slots = []
    for i, period in enumerate(periods, start=1):
        if i == 5:  # Add break after 4th period
            time_slots.append(f"Break: {current_time.strftime('%I:%M %p')} - {(current_time + break_duration).strftime('%I:%M %p')}")
            current_time += break_duration

        end_time = current_time + period_duration
        time_slots.append(f"{current_time.strftime('%I:%M %p')} - {end_time.strftime('%I:%M %p')}")
        current_time = end_time

    # Prepare timetable in a vertical format with classes as rows and time slots as columns
    timetable_data = {"Class": classes}
    for i, time_slot in enumerate(time_slots):
        column_data = []
        for class_name in classes:
            period_key = f"Period {i + 1}" if i < len(periods) else "Break"
            column_data.append(schedule[class_name].get(period_key, "Unassigned"))
        timetable_data[time_slot] = column_data

    timetable_df = pd.DataFrame(timetable_data)
    timetable_df.set_index("Class", inplace=True)

    st.subheader("School Timetable")
    st.table(timetable_df)
