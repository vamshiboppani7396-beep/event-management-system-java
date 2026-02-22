package com.cems.entity;



import jakarta.persistence.*;

@Entity
@Table(
    name = "volunteer_event",
    uniqueConstraints = {
        @UniqueConstraint(columnNames = {"volunteer_id", "event_id"})
    }
)
public class VolunteerEvent {

    public enum VolunteerStatus { PENDING, APPROVED, REJECTED, REMOVED }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @ManyToOne
    @JoinColumn(name = "volunteer_id")
    private User volunteer;

    @ManyToOne
    @JoinColumn(name = "event_id")
    private Event event;

    @Enumerated(EnumType.STRING)
    private VolunteerStatus status;

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public User getVolunteer() {
		return volunteer;
	}

	public void setVolunteer(User volunteer) {
		this.volunteer = volunteer;
	}

	public Event getEvent() {
		return event;
	}

	public void setEvent(Event event) {
		this.event = event;
	}

	public VolunteerStatus getStatus() {
		return status;
	}

	public void setStatus(VolunteerStatus status) {
		this.status = status;
	}

   
}
