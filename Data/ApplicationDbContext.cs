using EventEase.Models;
using Microsoft.EntityFrameworkCore;

namespace EventEase.Data
{
    public class ApplicationDbContext : DbContext
    {
        public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options)
            : base(options)
        {
        }

        public DbSet<Venue> Venues { get; set; }
        public DbSet<Models.Event> Events { get; set; }
        public DbSet<Booking> Bookings { get; set; }
        public DbSet<Models.EventType> EventTypes { get; set; }
        public DbSet<BookingDetailsView> BookingDetailsViews { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<BookingDetailsView>()
                .HasNoKey()
                .ToView("vw_BookingDetails");

            modelBuilder.Entity<Booking>()
                .HasOne(b => b.Event)
                .WithMany(e => e.Bookings)
                .HasForeignKey(b => b.EventId)
                .OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<Booking>()
                .HasOne(b => b.Venue)
                .WithMany(v => v.Bookings)
                .HasForeignKey(b => b.VenueId)
                .OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<Models.EventType>().HasData(
                new Models.EventType { EventTypeId = 1, TypeName = "Conference" },
                new Models.EventType { EventTypeId = 2, TypeName = "Wedding" },
                new Models.EventType { EventTypeId = 3, TypeName = "Concert" },
                new Models.EventType { EventTypeId = 4, TypeName = "Exhibition" },
                new Models.EventType { EventTypeId = 5, TypeName = "Other" }
            );
        }
    }
}
