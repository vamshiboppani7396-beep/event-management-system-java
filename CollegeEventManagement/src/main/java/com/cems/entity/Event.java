package com.cems.entity;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import jakarta.persistence.*;

@Entity
@Table(name = "events")
public class Event {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String title;          // Event name
    private String description;
    private LocalDate eventDate;   // Event date
    private String location;       // Venue

    // List of volunteers assigned via VolunteerEvent
    @ManyToMany
    @JoinTable(
        name = "volunteer_event",
        joinColumns = @JoinColumn(name = "event_id"),
        inverseJoinColumns = @JoinColumn(name = "volunteer_id")
    )
    private List<User> volunteers = new ArrayList<>();

    // List of student registrations
    @OneToMany(mappedBy = "event", fetch = FetchType.LAZY)
    private List<Registration> registrations = new ArrayList<>();

    // =======================
    // Constructors
    // =======================
    public Event() {}

    // =======================
    // Getters & Setters
    // =======================
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public LocalDate getEventDate() { return eventDate; }
    public void setEventDate(LocalDate eventDate) { this.eventDate = eventDate; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public List<User> getVolunteers() { return volunteers; }
    public void setVolunteers(List<User> volunteers) { this.volunteers = volunteers; }

    public List<Registration> getRegistrations() { return registrations; }
    public void setRegistrations(List<Registration> registrations) { this.registrations = registrations; }
}
