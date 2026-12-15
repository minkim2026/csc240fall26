# Recruitment Tracking System

## 1. Project Overview

The Recruitment Tracking System is a MySQL database application designed to manage the recruitment process.

It manages job postings, applicants, job applications, and interview schedules while tracking application status changes.

## 2. Database Tables

•	Job: Stores job posting information, including job titles, departments, job descriptions, posting dates, and closing dates.

•	Applicant: Stores applicant information, including their names, email addresses, and phone numbers.

•	Application: Records job applications, including applicant IDs, job IDs, application dates, and application statuses.

•	Interview: Stores interview schedules and results.

•	Application Status History: Records application events, including status changes, insertions, and deletions.

## 3. Database Objects

•	Stored Procedures: Create job postings, record applications, and schedule interviews.

•	Functions: Count applications by job and job postings by department.

•	Views: Display application details and recruitment summaries.

•	Triggers: Automatically record application events and update application status when an interview is scheduled.

## 4. User Permissions

•	recruitment_admin: Full database access.

•	recruiter_user: Manages job postings and applicant information, executes stored procedures, and views recruitment data.

•	recruitment_viewer: Read-only access to application views.

## 5. Project Goal

This project demonstrates relational database design and practical SQL skills through a recruitment tracking system, including data validation, automated logging, reporting, and role-based access control.
