namespace ChimeraLab.Data.Entities;

public class Saved : BaseEntity
{
    public User User { get; set; }
    public Creature? Hybrid { get; set; }
    public Creature? Base { get; set; }
    public Creature? Donor { get; set; }
}