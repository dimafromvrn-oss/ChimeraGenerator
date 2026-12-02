namespace ChimeraLab.Data.Entities;

public class SpeedCreature : BaseEntity
{
    public SpeedType Speed { get; set; }
    public Creature Creature { get; set; }
    public int Value { get; set; }
}