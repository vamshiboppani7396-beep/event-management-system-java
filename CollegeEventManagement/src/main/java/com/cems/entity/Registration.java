package com.cems.entity;

import jakarta.persistence.*;

@Entity
@Table(
    name = "registrations",
    uniqueConstraints = @UniqueConstraint(columnNames = {"user_id", "event_id"})
)
public class Registration {

    public enum RegistrationStatus {
        PENDING, APPROVED, REJECTED
    }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "event_id", nullable = false)
    private Event event;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private RegistrationStatus status;

    // Default constructor required by JPA
    public Registration() {}

    // Convenience constructor
    public Registration(User user, Event event, RegistrationStatus status) {
        this.user = user;
        this.event = event;
        this.status = status;
    }

    // Getters and setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public Event getEvent() { return event; }
    public void setEvent(Event event) { this.event = event; }

    public RegistrationStatus getStatus() { return status; }
    public void setStatus(RegistrationStatus status) { this.status = status; }

    // Optional: toString, equals, hashCode
    @Override
    public String toString() {
        return "Registration{" +
                "id=" + id +
                ", user=" + (user != null ? user.getId() : null) +
                ", event=" + (event != null ? event.getId() : null) +
                ", status=" + status +
                '}';
    }
}
