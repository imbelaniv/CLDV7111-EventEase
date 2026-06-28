using Microsoft.EntityFrameworkCore;

namespace EventEase.Models
{
    [Keyless]
    public class BookingDetailsView
    {
        public int BookingId { get; set; }
        public DateTime BookingDate { get; set; }
        public string EventName { get; set; } = string.Empty;
        public DateTime EventDate { get; set; }
        public string? EventDescription { get; set; }
        public string EventTypeName { get; set; } = string.Empty;
        public string VenueName { get; set; } = string.Empty;
        public string Location { get; set; } = string.Empty;
        public int Capacity { get; set; }
        public bool IsAvailable { get; set; }
    }
}
